# Command-line demo for ARA 5450 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5450"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5450.summary(lang)
puts Ara5450.privacy_note(lang)
puts
puts "== Ideas =="
Ara5450::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5450.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5450.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5450.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5450::Task.new("venue", true), Ara5450::Task.new("cake")]
guests = [Ara5450::Guest.new("Ana", 1, true), Ara5450::Guest.new("Bob", 1)]
moments = [Ara5450::Moment.new("19:00", "arrival"), Ara5450::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5450.tasks_done(tasks)}/#{tasks.size} (#{Ara5450.progress(Ara5450.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5450.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5450.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5450.budget_share(195.5, guests.size)}"
puts Ara5450.retrospective(moments, lang)
puts Ara5450.welcome("Allyson", lang)
