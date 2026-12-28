# Command-line demo for ARA 5759 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5759"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5759.summary(lang)
puts Ara5759.privacy_note(lang)
puts
puts "== Ideas =="
Ara5759::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5759.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5759.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5759.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5759::Task.new("venue", true), Ara5759::Task.new("cake")]
guests = [Ara5759::Guest.new("Ana", 1, true), Ara5759::Guest.new("Bob", 1)]
moments = [Ara5759::Moment.new("19:00", "arrival"), Ara5759::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5759.tasks_done(tasks)}/#{tasks.size} (#{Ara5759.progress(Ara5759.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5759.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5759.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5759.budget_share(195.5, guests.size)}"
puts Ara5759.retrospective(moments, lang)
puts Ara5759.welcome("Allyson", lang)
