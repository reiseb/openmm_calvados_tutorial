import numpy as np
import matplotlib.pyplot as plt
import pandas as pd

step, pe, temp, pre, rho = np.loadtxt(
    os.path.join(calc_path, "simulation.log"), 
    delimiter="\t", 
    usecols=()     # TODO: enter the relevant columns here
).T
time = step * dt.value_in_unit(picosecond)

figure = plt.figure(figsize=(8, 2.5), layout="constrained")

axes_pe = figure.add_subplot(1, 4, 1)
axes_pe.plot(time, pe)
axes_pe.set_xlabel("Time (ps)")
axes_pe.set_ylabel("Potential energy (kJ/mol)")

axes_temp = figure.add_subplot(1, 4, 2)
axes_temp.plot(time, temp)
axes_temp.set_xlabel("Time (ps)")
axes_temp.set_ylabel("Temperature (K)")

axes_pre = figure.add_subplot(1, 4, 3)
axes_pre.plot(time, pre)
axes_pre.set_xlabel("Time (ps)")
axes_pre.set_ylabel("Pressure (atm)")

axes_rho = figure.add_subplot(1, 4, 4)
axes_rho.plot(time, rho)
axes_rho.set_xlabel("Time (ps)")
axes_rho.set_ylabel("Density (g/mL)")

plt.show()
