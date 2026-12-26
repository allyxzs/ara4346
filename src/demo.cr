# Command-line demo for ARA 4346 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4346"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4346.summary(lang)
puts Ara4346.privacy_note(lang)
puts
puts "== Ideas =="
Ara4346::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4346.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4346.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4346.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4346::Task.new("venue", true), Ara4346::Task.new("cake")]
guests = [Ara4346::Guest.new("Ana", 1, true), Ara4346::Guest.new("Bob", 1)]
moments = [Ara4346::Moment.new("19:00", "arrival"), Ara4346::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4346.tasks_done(tasks)}/#{tasks.size} (#{Ara4346.progress(Ara4346.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4346.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4346.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4346.budget_share(195.5, guests.size)}"
puts Ara4346.retrospective(moments, lang)
puts Ara4346.welcome("Allyson", lang)
