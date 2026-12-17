#import "@local/radiant-flux:0.1.0": *

#show: flux-title.with("Test", "Magnus Sörensen")

= Test
my test page
#let U = 1500 //Volt
#let I = 10   //Ampere
#let P = U * I  //Watt
The total power from the project at #format(U, "V") and #format(I, "A") is #format(P, "W").

#let R1 = 1000
#let R2 = 1200
#let Uut = U * (R1 / (R1 + R2))

Using the voltage divider from:
$
  V_("out") = V_("in") dot frac("R1", "R2" + "R1") = #U dot #R1/(R2+R1)
$
Thus:
$
  V_("out") = #format(Uut, "v")
$

= Resistor
#let Rold = 234.126
#let Rnew = round-to-e(e-base.E24, Rold)
#assert(Rnew.value == 240, message: "Rvalue was not calculated correctly at E24")
Find the resistor in the E24 range that fits the value #format(Rold, "R") programmatically by using the function #Rnew.display

= PCB design
#let voltage = 400
#let clerance = ipc-clearance(voltage)
#let trace_width = 40
#let trace_length = 70
#let trace_height_oz = 3
#let trace_height = oz-to-cm(trace_height_oz)
#let trace_resistance = pcb-trace-resistance(mm-to-cm(trace_length), mm-to-cm(trace_width), trace_height)
Using ipc-clearance function for #format(voltage, "v") gives a clearance table like this:
#clerance

Assuming a PCB trace with the following shape:
/ Trace width: #mm-to-cm(trace_width)CM
/ Trace length: #mm-to-cm(trace_length)CM
/ Trace Height: #trace_height_oz Oz in cm  #trace_height CM

Thus under those conditions the trace resistance is #format(trace_resistance, "r")

= Current rating for via
#let via-type = "exposed"
#let temperature-change = 30
#let via-diam-mm = 2
#let via = current-rating-for-via(via-type, temperature-change, via-diam-mm)
Assuming we have a #via-type via and we except an temperature change of #format(temperature-change, "c") and
a via of size #via-diam-mm mm then the via could support up to #round(via) Ampere.


#let test = pcb-trace-width(65, 20, 3, 5)
#test.text-body

Trace with #round(test.trace-with) mm has the resistance of #format(test.trace-resistance, "r") that gives the total temperature of #format(test.trace-temp, "c")
