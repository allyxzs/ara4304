# Command-line demo for ARA 4304 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4304"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4304.summary(lang)
puts Ara4304.privacy_note(lang)
puts
puts "== Ideas =="
Ara4304::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4304.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4304.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4304.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4304::Task.new("venue", true), Ara4304::Task.new("cake")]
guests = [Ara4304::Guest.new("Ana", 1, true), Ara4304::Guest.new("Bob", 1)]
moments = [Ara4304::Moment.new("19:00", "arrival"), Ara4304::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4304.tasks_done(tasks)}/#{tasks.size} (#{Ara4304.progress(Ara4304.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4304.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4304.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4304.budget_share(195.5, guests.size)}"
puts Ara4304.retrospective(moments, lang)
puts Ara4304.welcome("Allyson", lang)
