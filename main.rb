require 'io/console'
require_relative "coords"
require_relative "npc"
require_relative "item"

canvas_w = 60
canvas_h = 15

NPC.w = canvas_w
NPC.h = canvas_h
Item.w = canvas_w
Item.h = canvas_h

NPC.new('Jeff', 'thief')
NPC.new('George', 'guard')
NPC.new('Joe', 'civilian')
Item.new

running = true

t1 = Thread.new {
  while running
    input_char = STDIN.getch
    running = false if input_char == 's'
  end
}

t2 = Thread.new {

  while running
    system("clear") || system("cls")
    
    canvas_h.times do |y|
      canvas_w.times do |x|
        
        char = ' '
        
        NPC.all.each do |npc|
          char = npc.char if npc.in_pos?(x, y)
        end

        Item.all.each do |item|
          char = item.char if item.in_pos?(x, y)
        end
        
        print char
      end
      print "\n\r"
    end

    NPC.do(:info)
    NPC.do(:think)

    sleep(0.2)
  end
}

t1.join
t2.join