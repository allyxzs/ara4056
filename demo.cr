# Command-line demo for ARA 4056 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4056"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4056.summary(lang)
puts Ara4056.privacy_note(lang)
puts
puts "== Ideas =="
Ara4056::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4056.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4056.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4056.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4056::Task.new("venue", true), Ara4056::Task.new("cake")]
guests = [Ara4056::Guest.new("Ana", 1, true), Ara4056::Guest.new("Bob", 1)]
moments = [Ara4056::Moment.new("19:00", "arrival"), Ara4056::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4056.tasks_done(tasks)}/#{tasks.size} (#{Ara4056.progress(Ara4056.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4056.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4056.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4056.budget_share(195.5, guests.size)}"
puts Ara4056.retrospective(moments, lang)
puts Ara4056.welcome("Allyson", lang)
