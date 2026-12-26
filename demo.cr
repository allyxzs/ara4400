# Command-line demo for ARA 4400 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4400"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4400.summary(lang)
puts Ara4400.privacy_note(lang)
puts
puts "== Ideas =="
Ara4400::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4400.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4400.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4400.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4400::Task.new("venue", true), Ara4400::Task.new("cake")]
guests = [Ara4400::Guest.new("Ana", 1, true), Ara4400::Guest.new("Bob", 1)]
moments = [Ara4400::Moment.new("19:00", "arrival"), Ara4400::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4400.tasks_done(tasks)}/#{tasks.size} (#{Ara4400.progress(Ara4400.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4400.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4400.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4400.budget_share(195.5, guests.size)}"
puts Ara4400.retrospective(moments, lang)
puts Ara4400.welcome("Allyson", lang)
