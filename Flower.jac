"""Drawing a Love Flower with Jac + Turtle"""

walker LoveFlower {
    can draw with entry
}

impl LoveFlower.draw {
    py {
        import turtle
        import colorsys

        # Setup screen
        turtle.bgcolor("black")
        t = turtle.Turtle()
        t.speed(0)
        turtle.colormode(255)

        n = 36   # number of petals
        h = 0    # hue

        for i in range(n):
            c = colorsys.hsv_to_rgb(h, 1, 1)
            color = (int(c[0]*255), int(c[1]*255), int(c[2]*255))
            t.color(color)
            t.circle(100)
            t.left(360/n)
            h += 1/n

        t.hideturtle()
        turtle.done()
    }
}

with entry {
    root spawn LoveFlower()
}
