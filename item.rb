class Item
  include Coords

  def initialize
    self.char = '.'
    self.class.push(self)
  end
end
