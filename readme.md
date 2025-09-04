# Palm Vein Recognition – Feature Extraction Pipeline (MATLAB)

## 📌 Abstract
Biometric authentication using palm vein patterns has emerged as a secure and reliable method due to the uniqueness and difficulty of forging subcutaneous vein structures.  

This project implements a **complete MATLAB-based image processing pipeline** for palm vein feature extraction. The method integrates preprocessing, edge-preserving filtering, morphological enhancement, directional filtering, and feature encoding to generate a compact **binary signature** suitable for biometric applications.

---

## 📂 Datasets

The full palm vein datasets are **not included in this repository** due to size and licensing restrictions.  
Instead, a few **sample images** are provided in the `sample_data/` folder for demonstration.  

This project was developed and tested using the following publicly available palm vein datasets:
- **FYODB**  
- **PlusVein**  
- **VERA Vein**  

If you want to run experiments on the complete datasets, you can request or download them from their respective official sources or publications.

---

## 🏗️ Project Workflow

The pipeline follows a structured sequence of steps:


1. **RAW TO ROI Image Conversion**
   - Convert the obtained raw image to roi image.

2. **Image Acquisition & Preprocessing**
   - Convert to grayscale (if RGB).
   - Resize to `256×256` using bicubic interpolation.
   - Median filtering (`10×10`) for noise removal.
   - CLAHE (Contrast Limited Adaptive Histogram Equalization) for contrast enhancement.

3. **Vein Pattern Enhancement**
   - Anisotropic diffusion filtering (Perona–Malik).
   - Morphological closing to fill gaps.
   - Image subtraction (Closed – Diffused) to highlight veins.

4. **Segmentation & Binarization**
   - Adaptive thresholding to obtain binary vein images.

5. **Directional Filtering**
   - Apply motion filters at angles `0°–150°` in `30°` steps.
   - Take max response across filters → highlights linear vein structures in all directions.

6. **Morphological Refinement**
   - Closing, dilation, bridging, thinning.
   - Skeletonization of vein structures.

7. **Feature Encoding**
   - Uniform sampling (every 9th pixel).
   - Store as:
     - **CSV** (`image_pixels.csv`, `sampled_binary_data.csv`)
     - **Binary image** (`final.png`)
     - **Binary string** (`binary_string_result.txt`)

---

## 🖼️ Example Results

| Stage                  | Image |
|-------------------------|-------|
| Original Input          | ![Original](/src/input/1.png) |
| CLAHE Enhanced          | (placeholder) |
| Anisotropic Diffusion   | (placeholder) |
| Directional Filtered    | (placeholder) |
| Final Binary Vein Map   | ![Final](/src/output/all.png) |

*(You can replace placeholders with actual intermediate images.)*

---

## 🚀 How to Run

### Requirements
- MATLAB **R2020a or later**
- Image Processing Toolbox

### Steps
1. Clone the repository:
   ```bash
   git clone https://github.com/your-username/Palm-Vein-Recognition.git
   cd Palm-Vein-Recognition/src


2. Run the main script in MATLAB:
   ```bash
   feature_extraction.m


## 📂 Outputs

Outputs will be saved in the `outputs/` folder:

- `final.png` → processed binary vein image  
- `image_pixels.csv` → binary pixel matrix  
- `sampled_binary_data.csv` → downsampled binary matrix  
- `binary_string_result.txt` → compact binary string  

---

## 📂 Repository Structure



```
Palm-Vein-Recognition/
│── README.md
|── references.md
│── src
│ └── feature_extraction.m
│── input/
│ └── 1.png
│── outputs/
│ ├── final.png
│ ├── image_pixels.csv
│ ├── sampled_binary_data.csv
│ └── binary_string_result.txt
│ └── all.png
│── Minor_Project_2025_Report.pdf
```




---

## 📊 Results & Observations

- CLAHE and anisotropic diffusion significantly improved vein contrast.  
- Directional filtering captured veins at multiple orientations.  
- Final binary string provides a **compact representation** of the palm vein pattern.  
- Feature encoding is efficient for storage and fast comparisons (e.g., using **Hamming distance**).  

---

## 🔮 Future Work

- Automatic ROI (Region of Interest) detection.  
- Incorporating **CNN-based feature extraction**.  
- Matching and classification (SVM/KNN/Deep Learning).  
- Multimodal biometrics (palm vein + palmprint).  
- Real-time optimization for embedded/mobile devices.  

---

## 📖 References

- **Minor Project Report 2025** – *Exploiting Palm Vein Biometric Features for Enabling Seamless Detection and Isolation of Pirated Hardware Coprocessor IPs during SoC Integration*  
- Zhang, H., & Li, X. (2019). *Palm Vein Recognition Technology: Applications and Challenges*. IEEE Transactions on Biometrics, Behavior, and Identity Science.  
- Patel, J. K. et al. (2020). *Palm vein identification using adaptive local binary pattern*. IJCSIS.  
- Huang, H. et al. (2021). *A Review of Palm Vein Recognition: Challenges and Future Directions*.  

---



## 👨‍💻 Authors

- **Gaurav Mamgain** – IIIT Bhopal (22U02039)  
- **Manjeet** – IIIT Bhopal (22U02048)  

**Supervisor:** Dr. Rahul Chaurasia, Assistant Professor, Dept. of CSE, IIIT Bhopal  

---

⭐ If you found this helpful, consider giving the repo a **star**!

