module Coords
  attr_accessor :x, :y, :char

  def after_init
    self.random_position
  end

  def random_position
    self.x = rand(self.class.w)
    self.y = rand(self.class.h)
  end

  def in_pos? (x, y)
    self.x == x && self.y == y
  end

  def self.included(base)
    base.extend(ClassMethods)
  end

  module ClassMethods
    attr_accessor :w, :h

    def all
      @all || []
    end
    
    def push(instance)
      @all ||= []
      @all << instance
      instance.after_init
    end
  
    def do(action)
      self.all.each do |npc|
        npc.send(action)
      end
    end
  end
end
