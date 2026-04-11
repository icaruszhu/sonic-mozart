# -*- mode: sonic-pi -*-
# Mozart K545, First Movement
# CZ: This version has added section markers (e.g. expostion, development, recaputlation etc.)
# Code manually by Chen Zhu, Chris Hill & Rosie-May Kennedy  6 July 2024

#Chen W. Zhu, Chris Hill, Rosie-May Kennedy (University of Birmingham), “Sonic Mozart: Coding Mozart’s Piano Sonata No. 16 in C Major (K545) in Sonic Pi with a Programmatic Approach” (Summer 2024) at https://github.com/icaruszhu/sonic-mozart

# #TODO | cz's note: find a better way of coding full-bar trills in bars 25 & 70

#-----note duration ------------------
w = 4.0 # whole note; semibreve
h = 2.0 # half note; minim
dq = 1.5 # dotted quarter note
q = 1.0 # quarter note; crotchet
de = 0.75 # dotted eighth note
e = 0.5 # eighth note; quaver
s = 0.25 # sixteenth note; semiquaver
dsq = 0.125 # thirty-second note; demisemiquaver
t1 = 1.0/3 # triplet in one beat
t2 = 2.0/3 # triplet in two beat

#---------------------------
# Right hand: bar top (bt1, bb2...)
# Exposition (repeat once): bars 1-28
bt1 = lambda { play_pattern_timed [:c5, :e5, :g5], [h, q, q]}
bt2 = lambda { play_pattern_timed [:b4, :c5, :d5, :c5, :r], [dq, s, s, q, q]}
bt3 = lambda { play_pattern_timed [:a5, :g5, :c6], [h, q, q]}
bt4 = lambda { play_pattern_timed [:g5, :f5, :e5, :f5, :e5, :r], [q, e, s, s, q, q]}
bt5 = lambda { play_pattern_timed (scale :A, :aeolian).reflect, [e, *(knit s, 14)]}
bt6 = lambda { play_pattern_timed (scale :G, :mixolydian).reflect, [e, *(knit s, 14)]}
bt7 = lambda { play_pattern_timed (scale :F, :lydian).reflect, [e, *(knit s, 14)]}
bt8 = lambda { play_pattern_timed (scale :E, :phrygian).reflect, [e, *(knit s, 14)]}
bt9 = lambda { play_pattern_timed [:d4, :e4, :f4, :g4, :a4, :b4, :cs5, :d5, :a4, :b4, :cs5, :d5, :e5, :f5, :g5], [e, *(knit s, 14)]}
bt10 = lambda { play_pattern_timed [:a5, :b5, :c6, :b5, :a5, :g5, :f5, :e5, :f5, :g5, :a5, :g5, :f5, :e5, :d5, :c5], s}
bt11 = lambda { play_pattern_timed [:b4, :g5, :e5, :c5, :d5, :g5, :e5, :c5], e}
bt12 = lambda { play_pattern_timed [:d5, (chord :g4, :M, invert: 1), :g4, :r], q}
bt13 = lambda { sleep w}
bt14 = lambda { play_pattern_timed [:d6, :b5, :g5, :a5, :b5, :a5, :g5], [e, e, dq, s, s, e, e]}
bt15 = lambda { play_pattern_timed [:g5, :fs5, :fs5, :r], [de, s, q, h]}
bt16 = bt14
bt17 = bt15
bt18 = lambda { play_pattern_timed [:d6, :r, *(chord :e5, :m7).reverse, :r, :e5, :g5, :e5], [q, *(knit s, 4)]}
bt19 = lambda { play_pattern_timed [:c6, :r, *(chord :d5, :dom7).reverse, :r, :d5, :fs5, :d5], [q, *(knit s, 4)]}
bt20 = lambda { play_pattern_timed [:b5, :r, *(chord :c5, :M7).reverse, :r, :c5, :e5, :c5], [q, *(knit s, 4)]}
bt21 = lambda { play_pattern_timed [:a5, :r, *(chord :b4, :m7).reverse, :r, *(chord :g4, :M, invert: 1).reverse], [q, *(knit s, 4)]}
bt22 = lambda { play_pattern_timed [:a4, :b4, :c5, :ds5, :e5], [h, s, de, s, de]}
bt23 = lambda { play_pattern_timed [:gs5, :a5, :b5, :a5, :gs5, :a5, :c6, :a5, :c6, :a5], [s, de+e, *(knit dsq, 4), *(knit e, 4)]}
bt24 = lambda { play_pattern_timed [:b5, :g5, :d6, :c6, :b5, :a5, :g5], [e, e, h, *(knit s, 4)]}

# whole-bar trill (paly 16 notes in total)
# bt25 = lambda { play_pattern_timed [:a5], w}
# #DBL-CHK: is this calculation correct?
#bt25 = play_pattern_timed [*[:g5, :a5]*16], [4.0/16] # 4.0/32; 0.25; 32nd note; demisemiquaver 
bt25 = lambda{play_pattern_timed [*[:g5, :a5]*16], [w/32]} # 4.0/32; 0.125; 32nd note; demisemiquaver 

bt26 = lambda { play_pattern_timed [:g5, *(chord :g4, :M, invert: 2).reverse.reflect.drop(1), *(chord :g5, :M).reverse.reflect.butlast, *(chord :fs5, :dim).reverse.reflect.butlast], [q, *(knit s, 12)]}
bt27 = lambda { play_pattern_timed [:g5, *(chord :g3, :M, invert: 2).reverse.reflect.drop(1), *(chord :g4, :M).reverse.reflect.butlast, *(chord :fs4, :dim).reverse.reflect.butlast], [q, *(knit s, 12)]}
bt28 = lambda { play_pattern_timed [:g4, [:d5, :b5], [:b4, :g5], :r], q}

# Development and Recapitulation (repeat once):bars 29-73
bt29 = lambda { play_pattern_timed [:g4, *(chord :g4, :m, invert: 2).reverse.reflect.drop(1), *(chord :g5, :m).reverse.reflect.butlast, *(chord :fs5, :dim).reverse.reflect.butlast], [q, *(knit s, 12)] }
bt30 = lambda { play_pattern_timed [:g5, *(chord :g3, :m, invert: 2).reverse.reflect.drop(1), *(chord :g4, :m).reverse.reflect.butlast, *(chord :fs4, :dim).reverse.reflect.butlast], [q, *(knit s, 12)] }
bt31 = lambda { play_pattern_timed [:g4, :r, :g5, :bb5, :a5, :g5, :f5, :e5, :d5], [q, q+s, *(knit s, 7)] }
bt32 = lambda { play_pattern_timed [:cs5, :r, :cs6, :e6, :d6, :cs6, :bb5, :a5, :g5], [q, q+s, *(knit s, 7)] }
bt33 = lambda { play_pattern_timed [:f5, *(chord :d4, :m, invert: 2).reverse.reflect.drop(1), *(chord :d5, :m).reverse.reflect.butlast, *(chord :cs5, :dim).reverse.reflect.butlast], [q, *(knit s, 12)] }
bt34 = lambda { play_pattern_timed [:d5, *(chord :d3, :m, invert: 2).reverse.reflect.drop(1), *(chord :d4, :m).reverse.reflect.butlast, *(chord :cs4, :dim).reverse.reflect.butlast], [q, *(knit s, 12)] }
bt35 = lambda { play_pattern_timed [:r, *(scale :d4, :melodic_minor_asc), :r], [*(knit s, 8), q, q]}
bt36 = lambda { play_pattern_timed [:r, *(scale :a4, :melodic_minor_asc).drop(1), :b5, :r], [*(knit s, 8), q, q]}
bt37 = lambda { play_pattern_timed [:r, :a5, *(scale :f5, :lydian).reverse.drop(1), :r], [*(knit s, 8), q, q]}
bt38 = lambda { play_pattern_timed [:r, :g5, *(scale :e5, :phrygian).reverse.drop(1), :r], [*(knit s, 8), q, q]}
bt39 = lambda { play_pattern_timed [:r, :f5, *(scale :d5, :dorian).reverse.drop(1), :r], [*(knit s, 8), q, q]}
bt40 = lambda { play_pattern_timed [:r, :e5, *(scale :a4, :harmonic_minor, num_octaves: 2).reverse.drop(6).drop_last(2), :r], [*(knit s, 8), q, q]}
bt41 = lambda { play_pattern_timed [:r, :bb4, *(scale :e4, :locrian).reverse.reflect.drop(1)], s}
bt42 = lambda { play_pattern_timed [:f5, :a5, :c6], [h, q, q]}
bt43 = lambda { play_pattern_timed [:e5, :f5, :g5, :f5, :r], [dq, s, s, q, q]}
bt44 = lambda { play_pattern_timed [:d6, :c6, :f6], [h, q, q]}
bt45 = lambda { play_pattern_timed [:c6, :bb5, :a5, :bb5, :a5, :r], [q, e, s, s, q, q]}
bt46 = lambda { play_pattern_timed (scale :d5, :aeolian).reflect, [e, *(knit s, 14)]}
bt47 = lambda { play_pattern_timed (scale :c5, :mixolydian).reflect, [e, *(knit s, 14)]}
bt48 = lambda { play_pattern_timed (scale :bb4, :lydian).reflect, [e, *(knit s, 14)]}
bt49 = lambda { play_pattern_timed (scale :a4, :phrygian).reflect, [e, *(knit s, 14)]}
bt50 = lambda { play_pattern_timed [:a5, :r, [:c5, :a5]], [q, h, q]}
bt51 = lambda { play_pattern_timed [[:c5, :g5], :r, [:c5, :g5]], [q, h, q]}
bt52 = lambda { play_pattern_timed [[:c5, :f5], :r, [:b4, :f5]], [q, h, q]}
bt53 = lambda { play_pattern_timed [[:c5, :e5], :r, [:c5, :e5]], [q, h, q]}
bt54 = lambda { play_pattern_timed [*(scale :d4, :melodic_minor_asc).rotate(-1), :d5, *(scale :a4, :hindu).drop_last], s}
bt55 = lambda { play_pattern_timed [*(scale :e5, :phrygian).drop_last(2).reflect.drop(3), *(scale :c5, :major).drop_last(2).reflect.drop(3)], s}
bt56 = lambda { play_pattern_timed [:b4, *(chord :c5, :M).reverse, :d5, *(chord :c5, :M).reverse], e}
bt57 = lambda { play_pattern_timed [:d5, (chord :g4, :M, invert: 1), :g4, :r], q}
bt58 = lambda { sleep w}
bt59 = lambda { play_pattern_timed [*(chord :c5, :M).reverse, :d5, :e5, :d5, :c5], [e, e, dq, s, s, e, e]}
bt60 = lambda { play_pattern_timed [:c5, :b4, :b4, :r], [de, s, q, h]}
bt61 = bt59
bt62 = bt60
bt63 = lambda { play_pattern_timed [:g5, :r, *(chord :a4, :m7).reverse, :r, :a4, :c5, :a4], [q, *(knit s, 4)]}
bt64 = lambda { play_pattern_timed [:f5, :r, *(chord :g4, :dom7).reverse, :r, :g5, :b5, :g5], [q, *(knit s, 4)]}
bt65 = lambda { play_pattern_timed [:e6, :r, *(chord :f5, :M7).reverse, :r, :f5, :a5, :f5], [q, *(knit s, 4)]}
bt66 = lambda { play_pattern_timed [:d6, :r, *(chord :e5, :m7).reverse, :r, *(chord :c5, :M, invert: 1).reverse], [q, *(knit s, 4)]}
bt67 = lambda { play_pattern_timed [:d5, :cs5, :d5, :cs5, :d5], [h, s, de, s, de]}
bt68 = lambda { play_pattern_timed [:a5, :gs5, :a5, :gs5, :a5], [h, s, de, s, de]}
bt69 = lambda { play_pattern_timed (scale :c5, :major, num_octaves: 2).drop_last(5).reflect.drop(4), [e, *(knit s, 14)]}

# whole-bar trill 
#bt70 = lambda { play_pattern_timed [:d5], w}
bt70 = lambda {play_pattern_timed [*[:c5, :d5]*16], [w/32]} # 4.0/32; 0.125; 32nd note; demisemiquaver 

bt71 = lambda { play_pattern_timed [:c5, *(chord :c4, :M, invert: 2).reverse.reflect.drop(1), *(chord :c5, :M).reverse.reflect.butlast, *(chord :b4, :dim).reverse.reflect.butlast], [q, *(knit s, 12)]}
bt72 = lambda { play_pattern_timed [:c5, *(chord :c3, :M, invert: 2).reverse.reflect.drop(1), *(chord :c4, :M).reverse.reflect.butlast, *(chord :b3, :dim).reverse.reflect.butlast], [q, *(knit s, 12)]}
bt73 = lambda { play_pattern_timed [:c4, (chord, :c5, :M, invert: 1), :c5, :r], q}


#---------------------------
# Left hand: bar bottom (bb1, bb2..)
bb1 = alberti = lambda {play_pattern_timed [:c4, :g4, :e4, :g4, :c4, :g4, :e4, :g4], [e]}

bb2  = lambda {play_pattern_timed [:d4, :g4, :f4, :g4, :c4, :g4, :e4, :g4], [e]}

# #DBL-CHK: bb3 & bb4
bb3 = lambda {play_pattern_timed [:c4, :a4, :f4, :a4, :c4, :g4, :e4, :g4], [e]}

bb4 = lambda {play_pattern_timed [:b3, :g4, :d4, :g4, :c4, :g4, :e4, :g4], [e]}

bb5 = lambda {play_pattern_timed [:f4, :r, :r, [:c4, :f3]], [q]}

bb6 = lambda {play_pattern_timed [[:c4, :e3], :r, :r, [:c4, :e3]], [q]}
bb7 = lambda {play_pattern_timed [[:b3, :d3], :r, :r, [:b3, :d3]], [q]}
bb8 = lambda {play_pattern_timed [[:c4, :c3], :r, :r, [:e3, :c3]], [q]}
bb9 = lambda {play_pattern_timed [[:a3, :f3]], [w]}
bb10 = lambda {play_pattern_timed [:f3, :g3, :a3, :fs3], [dq, e, dq, e]}
bb11 = lambda {play_pattern_timed [*[:g2, :b2, :d3, :g3, :g2, :c3, :e3, :g3]*2 ], [s]}
bb12 = lambda {play_pattern_timed [:g2, :g3, :g2, :r], [q]}
bb13 = lambda {play_pattern_timed [:cs4, :d4, :cs4, :d4, :cs4, :d4, :cs4, :d4, :c4, :d4, :c4, :d4, :c4, :d4, :c4, :d4], [s]}

# same as bb16
bb14 = lambda {play_pattern_timed [*[:b3, :d4, :b3, :d4]*4], [s]}
bb15 = lambda {play_pattern_timed [:c4, :d4, :b3, :d4, :a3, :d4, :b3, :d4, :c4, :d4, :b3, :d4, :c4, :d4, :a3, :d4], [s]}

# same as bb14
bb16 = bb14
bb17 = lambda {play_pattern_timed [:c4, :d4, :b3, :d4, :a3, :d4, :b3, :d4, :c4,  :d4, :b3, :d4, :c4, :d4, :a3, :d4], [s]}
bb18 = lambda {play_pattern_timed [:r, :b3, :d4, :g4, :b4, :r, :c4, :e4, :g4, :c5], [s,s,s,s,q,s,s,s,s,q]}
bb19 = lambda {play_pattern_timed [:r, :a3, :c4, :fs4, :a4, :r, :b3, :d4, :fs4, :b4], [s,s,s,s,q,s,s,s,s,q]}
bb20 = lambda {play_pattern_timed [:r, :g3, :b3, :e4, :g4, :r, :a3, :c4, :e4, :a4], [s,s,s,s,q,s,s,s,s,q]}
bb21 = lambda {play_pattern_timed [:r, :fs3, :a3, :d4, :fs4, :r, :g3, :b3, :d4, :g4], [s,s,s,s,q,s,s,s,s,q]}
bb22 = lambda {play_pattern_timed (knit [:c4, :e4], 8), [e]}
bb23 = bb22
bb24 = lambda {play_pattern_timed [*[:d4, :b4, :g4, :b4]*4], [s]}
bb25 = lambda {play_pattern_timed [*[:d4, :c5, :fs4, :c5]*4], [s]}
bb26 = lambda {play_pattern_timed [[:b4, :g4], :r, :r, [:c5, :a4, :d4]], [q]}
bb27 = lambda {play_pattern_timed [[:b4, :g4], :r, :r, [:c4, :a3, :d3]], [q]}
bb28 = lambda {play_pattern_timed [[:b3, :g3], [:g3, :g2], [:g3, :g2], :r], [q]}

puts ("# Part II Development and Recapitulation: Repeat once")
bb29 = lambda {play_pattern_timed [[:g4, :g3], :r, :r, [:c5, :a4, :d4]], [q]}
bb30 = lambda {play_pattern_timed [[:bf4, :g4], :r, :r, [:c4, :a3, :d3]], [q]}
bb31 = lambda {play_pattern_timed [:r, :g2, :a2, :bf2, :c3, :d3, :e3, :fs3, :g3, :r], [s,s,s,s,s,s,s,s,q,q]}
bb32 = lambda {play_pattern_timed [:r, :a2, :b2, :cs3, :d3, :e3, :fs3, :gs3, :a3, :r], [s,s,s,s,s,s,s,s,q,q]}
bb33 = lambda {play_pattern_timed [[:d3, :d2], :r, :r, [:g4, :e4, :a3]], [q]}
bb34 = lambda {play_pattern_timed [[:f4, :d4], :r, :r, [:g3, :e3, :a2]], [q]}
bb35 = lambda {play_pattern_timed [[:f3, :d3], :r, :r, :d4, :f4, :e4, :d4, :c4, :b3, :a3], [q,q,s,s,s,s,s,s,s,s]}
bb36 = lambda {play_pattern_timed [:gs3, :r, :r, :gs3, :b3, :a3, :g3, :f3, :e3, :d3], [q,q,s,s,s,s,s,s,s,s]}
bb37 = lambda {play_pattern_timed [:c3, :r, :r, :d4, :a4, :g4, :f4, :e4, :d4, :c4], [q,q,s,s,s,s,s,s,s,s]}
bb38 = lambda {play_pattern_timed [:b3, :r, :r, :c4, :g4, :f4, :e4, :d4, :c4, :b3], [q,q,s,s,s,s,s,s,s,s]}
bb39 = lambda {play_pattern_timed [:a3, :r, :r, :b3, :f4, :e4, :d4, :c4, :b3, :a3], [q,q,s,s,s,s,s,s,s,s]}
bb40 = lambda {play_pattern_timed [:gs3, :r, :r, :a3, :c4, :b3, :a3, :g3, :f3, :e3], [q,q,s,s,s,s,s,s,s,s]}
bb41 = lambda {play_pattern_timed [:d3, [:bf3, :g3, :c3]], [h]}
bb42 = lambda {play_pattern_timed [:f4, :c5, :a4, :c5, :f4, :c5, :a4, :c5], [e]}
bb43 = lambda {play_pattern_timed [:g4, :c5, :bf4, :c5, :f4, :c5, :a4, :c5], [e]}
bb44 = lambda {play_pattern_timed [:f4, :d5, :bf4, :d5, :f4, :c5, :a4, :c5], [e]}
bb45 = lambda {play_pattern_timed [:e4, :c5, :g4, :c5, :f4, :c5, :a4, :c5], [e]}
bb46 = lambda {play_pattern_timed [:bf4, :r, :r, [:f4, :bf3]], [q]}
bb47 = lambda {play_pattern_timed [[:f4, :a3], :r, :r, [:f4, :a3]], [q]}
bb48 = lambda {play_pattern_timed [[:f4, :g3], :r, :r, [:e4, :g3]], [q]}
bb49 = lambda {play_pattern_timed [[:f4, :f3], :r, :r, :r ], [q]}
bb50 = lambda {play_pattern_timed [:f3, :g3, :a3, :bf3, :c4, :d4, :e4, :f4, :e4, :d4, :c4, :bf3, :a3, :g3, :f3], [e,s,s,s,s,s,s,s,s,s,s,s,s,s,s]}
bb51 = lambda {play_pattern_timed [:e3, :f3, :g3, :a3, :b3, :c4, :d4, :e4, :d4, :c4, :b3, :a3, :g3, :f3, :e3], [e,s,s,s,s,s,s,s,s,s,s,s,s,s,s]}
bb52 = lambda {play_pattern_timed [:d3, :e3, :f3, :g3, :a3, :b3, :c4, :d4, :c4, :b3, :a3, :g3, :f3, :e3, :d3], [e,s,s,s,s,s,s,s,s,s,s,s,s,s,s]}
bb53 = lambda {play_pattern_timed [:c3, :d3, :e3, :f3, :g3, :a3, :b3, :c4, :b3, :a3, :g3, :f3, :e3, :d3, :c3], [e,s,s,s,s,s,s,s,s,s,s,s,s,s,s]}
bb54 = lambda {play_pattern_timed [[:a3, :f3]], [w]}
bb55 = lambda {play_pattern_timed [:f3, :g3, :a3, :fs3], [dq,e,dq,e]}
bb56 = lambda {play_pattern_timed [:g2, :b2, :d3, :g3, :g2, :c3, :e3, :g3, :g2, :b2, :d3, :g3, :g2, :c3, :e3, :g3], [s]}
bb57 = lambda {play_pattern_timed [:g2, :g3, :g2, :r], [q]}
bb58 = lambda {play_pattern_timed [:fs4, :g4, :fs4, :g4,:fs4, :g4, :fs4, :g4, :f4, :g4, :f4, :g4, :f4, :g4, :f4, :g4], [s]}
bb59 = lambda {play_pattern_timed [*[:e4, :g4]*8], [s]}
bb60 = lambda {play_pattern_timed [:f4, :g4, :e4, :g4, :d4, :g4, :e4, :g4, :f4, :g4, :e4, :g4, :f4, :g4, :d4, :g4,], [s]}
bb61 = bb59
bb62 = bb60
bb63 = lambda {play_pattern_timed [:r, :e3, :g3, :c4, :e4, :r, :f3, :a3, :c4, :f4], [s,s,s,s,q,s,s,s,s,q]}
bb64 = lambda {play_pattern_timed [:r, :d3, :f3, :b3, :d4, :r, :e3, :g3, :b3, :e4], [s,s,s,s,q,s,s,s,s,q]}
bb65 = lambda {play_pattern_timed [:r, :c4, :e4, :a4, :c5, :r, :d4, :f4, :a4, :d5], [s,s,s,s,q,s,s,s,s,q]}
bb66 = lambda {play_pattern_timed [:r, :b3, :d4, :g4, :b4, :r, :c4, :e4, :g4, :c5], [s,s,s,s,q,s,s,s,s,q]}
bb67 = lambda {play_pattern_timed [:r, [:a4, :f4], [:a4, :f4], [:a4, :f4], [:a4, :f4], [:a4, :f4], [:a4, :f4], [:a4, :f4]], [e]}

bb68 = lambda {play_pattern_timed [:r, [:ef4, :c4, :fs3], [:ef4, :c4, :fs3], [:ef4, :c4, :fs3], [:ef4, :c4, :fs3], [:ef4, :c4, :fs3], [:ef4, :c4, :fs3], [:ef4, :c4, :fs3]], [e]}
bb69 = lambda {play_pattern_timed [*[:g3, :e4, :c4, :e4]*4], [s]}
bb70 = lambda {play_pattern_timed [*[:g3, :f4, :b3, :f4]*4], [s]}
bb71 = lambda {play_pattern_timed [[:e4,:c4], :r, :r, [:f4, :d4, :g3]], [q]}
bb72 = lambda {play_pattern_timed [[:e4,:c4], :r, :r, [:f3, :d3, :g2]], [q]}
bb73 = lambda {play_pattern_timed [[:e3,:c3], :c4, [:c3, :c2], :r], [q]}


#-------call the lambda functions--------------------
use_bpm 120
use_synth :piano 
#use_synth_defaults amp: 0.5

# generate function-call bar sequenances 
all_bt = (1..73).map{|n| "bt"+ n.to_s + ".call"} #==> ["bt1", "bt2"... "bt73"]
all_bb = (1..73).map{|n| "bb"+ n.to_s + ".call"} #==> ["bb1", "bb2"... "bb73"]

# print section markers
#---------------------------
# k545 bar_top line (bt): right hand (RH)
in_thread do
  puts "* EXPOSITION" 
  2.times do
    puts "**RH: 1st Theme: bars 1-4"
    (1..4).map {|n| eval all_bt[n-1]}
    puts "****---------------------------"

    # transition: bars 5-12
    puts "**RH: Transition: bars 5-12"
    (5..12).map {|n| eval all_bt[n-1]}
    puts "****---------------------------"

    # 2nd theme
    puts "** RH: 2nd theme in G: bars 13-28" 
    puts "***RH: expecting a whole-bar trill at bar 25 ==> [:g5,:a5]" 
    (13..28).map {|n| eval all_bt[n-1]}    
  end 
    puts "****---------------------------"

  2.times do
    puts "**RH: DEVELOPMENT AND RECAP"
    # development
    puts "**RH: DEVELOPMENT: bars 29-41" 
    (29..41).map {|n| eval all_bt[n-1]}
    puts "****---------------------------"

    # recaptitulation 
    puts "*RH: RECAP"
    puts "**RH: 1st Theme in F (subdominant): bars 42-45"
    (42..45).map {|n| eval all_bt[n-1]}
    puts "****---------------------------"
    
    # transition from 1st to 2nd theme
    puts "**RH: Transition from 1st to 2nd theme: bars 46-57"
    (46..57).map {|n| eval all_bt[n-1]}
    puts "****---------------------------"
    
    # 2nd theme in C 
    puts "**RH: 2nd theme in C: bars 58-70"
    puts "###LH: expecting a full-bar trill at bar 70 (:d5)"
    (58..70).map {|n| eval all_bt[n-1]}
    puts "****---------------------------"
    
    # codetta in C
    puts "**RH: codetta in C: bars 71-73"
    (71..73).map {|n| eval all_bt[n-1]}
    puts "****---------------------------"

  end
end

#---------------------------
# bars bottom (bb): left hand (LH)

in_thread do
  puts "#LH: EXPOSITION" 
  2.times do
    puts "##LH: 1st Theme: bars 1-4"
    (1..4).map {|n| eval all_bb[n-1]}
    puts "---------------------------"

    # transition: bars 5-12
    puts "##LH: Transition: bars 5-12"
    (5..12).map {|n| eval all_bb[n-1]}
    puts "---------------------------"

    # 2nd theme
    puts "##LH: 2nd theme in G: bars 13-28" 
    (13..28).map {|n| eval all_bb[n-1]}
    puts "---------------------------"
  end 

  puts "#LH: DEVELOPMENT AND RECAP"
  2.times do
    # development
    puts "##LH: DEVELOPMENT: bars 29-41" 
    (29..41).map {|n| eval all_bb[n-1]}
    puts "---------------------------"

    # recaptitulation 
    puts "#LH: RECAP"
    puts "##LH: 1st Theme in F (subdominant): bars 42-45"
    (42..45).map {|n| eval all_bb[n-1]}
    puts "---------------------------"
    
    # transition from 1st to 2nd theme
    puts "##LH: Transition from 1st to 2nd theme: bars 46-57"
    (46..57).map {|n| eval all_bb[n-1]}
    puts "---------------------------"
    
    # 2nd theme in C 
    puts "##LH: 2nd theme in C: bars 58-70"
    (58..70).map {|n| eval all_bb[n-1]}
    puts "---------------------------"

    # codetta in C
    puts "##LH: codetta in C: bars 71-73"
    (71..73).map {|n| eval all_bb[n-1]}
    puts "---------------------------"
  end
end
