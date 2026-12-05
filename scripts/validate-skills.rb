require "yaml"

root = File.expand_path("..", __dir__)
directories = Dir.glob(File.join(root, "skills", "*")).select { |path| File.directory?(path) }
abort "No skills found" if directories.empty?

directories.each do |directory|
  name = File.basename(directory)
  file = File.join(directory, "SKILL.md")
  abort "#{name}: missing SKILL.md" unless File.file?(file)
  parts = /\A---\n(.*?)\n---\n(.*)\z/m.match(File.read(file, encoding: "UTF-8"))
  abort "#{name}: missing YAML frontmatter or body" if !parts || parts[2].strip.empty?

  metadata = YAML.safe_load(parts[1])
  unless metadata.is_a?(Hash) && metadata["name"] == name &&
         name.match?(/\A[a-z0-9]+(?:-[a-z0-9]+)*\z/) && name.length <= 64
    abort "#{name}: invalid skill name"
  end

  description = metadata["description"]
  unless description.is_a?(String) && !description.strip.empty? && description.length <= 1024
    abort "#{name}: invalid description"
  end

  puts "Validated #{name}"
end
