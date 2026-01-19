# Digitize Plot

This repository contains MATLAB code for extracting numerical data points from plotted images (plot digitization). The digitization function is interactive and must be executed in MATLAB desktop (GUI) mode. It can be called from other scripts or functions, but it cannot run in batch or headless environments (e.g., `-batch`, `-nodisplay`).

The code can also be executed in GNU Octave (with a GUI/graphics backend enabled), but minor compatibility tweaks may be required since Octave does not fully support some MATLAB features (e.g., `table`/`writetable`).


The digitization process supports:
- Manual axis calibration
- Linear and logarithmic axes
- Interactive point selection
- Export to CSV and MAT formats

---
## Usage

### With explicit input and output files
```matlab
[xData, yData] = digitize_plot("figure.png", "extracted_data.csv");
```

### Run without capturing outputs 
(files are still saved but with default filenames)
```matlab
digitize_plot("figure.png", "extracted_data.csv");
```

### With file-selection dialog
```matlab
digitize_plot
```

---



## References

The example images and datasets included in this repository were digitized from the following sources:

1. **Silicon-Rich Nitride (SRN) refractive index data**

   α = 7 SRN data was extracted from Figure 1 of:

   O. Goldberg, R. Gherabli, J. Engelberg, J. Nijem, N. Mazurski, U. Levy, Silicon Rich Nitride Huygens Metasurfaces in the Visible Regime. Adv. Optical Mater. 2024, 12, 2301612.

   The digitized dataset is provided in: [extracted_data.csv](./extracted_data.csv)

2. **Sine curve and unit circle**

   The images [sine_curve.png](./sine_curve.png) and [unit_circle.png](./unit_circle.png) were sourced from:

   Boelkins, M.. The sine and cosine functions. In Active Prelude to Calculus. Retrieved January 18, 2026, from https://activecalculus.org/prelude/sec-circular-sine-cosine.html

These materials are used solely for demonstration and educational purposes.

---

## License

See the [LICENSE](LICENSE) file for details regarding the licensing of this repository.

---

##  Author

-   [Ayomide Ajayi](https://github.com/ayo-ajayi)