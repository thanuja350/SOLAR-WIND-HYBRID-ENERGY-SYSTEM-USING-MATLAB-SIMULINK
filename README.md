# 🌞💨 Solar-Wind Hybrid Energy System using MATLAB Simulink

## 📌 Project Overview
This project focuses on the **design and simulation of a hybrid renewable energy system** that integrates **solar photovoltaic (PV)** and **wind power generation** to meet residential load demand. The hybrid approach ensures a more reliable, efficient, and sustainable energy supply by compensating for the limitations of individual sources.  

The system is modeled and simulated in **MATLAB Simulink**, enabling performance analysis under varying solar irradiance and wind speed conditions.

---

## ⚡ Objectives
- To design a hybrid energy system combining **solar** and **wind** power.  
- To simulate the effect of **varying irradiance** and **wind speed** on power generation.  
- To calculate **total generated power**, compare it with **load demand**, and determine **net power balance**.  
- To visualize the system performance using Simulink Scopes.  

---

## 🛠️ Tools & Software Used
- **MATLAB R2020a or later**  
- **Simulink**  
- Optional: **MATLAB Toolboxes** (Renewable Energy, Simscape, Power Systems)

---

## 🧩 System Components
1. **Solar PV Subsystem**  
   - Input: Irradiance (W/m²)  
   - Gain block used for `Panel Area × Efficiency`  
   - Power output proportional to solar intensity  

2. **Wind Energy Subsystem**  
   - Input: Wind Speed (m/s)  
   - Power ∝ V³ (cube law of wind power)  
   - Gain block for `0.5 × ρ × A × Cp` (air density, rotor swept area, power coefficient)  

3. **Load Demand**  
   - Constant household load (e.g., 1500 W).  

4. **Total & Net Power Calculation**  
   - `Total Power = Solar Power + Wind Power`  
   - `Net Power = Total Power - Load Demand`  

5. **Scope**  
   - Displays power generation and load matching.  

---

## 🔬 Methodology
1. Define irradiance and wind speed data over **24 hours**.  
2. Model solar and wind subsystems in **MATLAB Simulink** using blocks (Gain, Product, Fcn, Sum).  
3. Combine outputs to compute **total power**.  
4. Subtract **load demand** to obtain **net power**.  
5. Use **Scope** block to visualize results.  

---

## 📜 MATLAB Script
A sample script to auto-generate the Simulink model:

```matlab
clc;
clear all;

modelName = 'SolarWindHybridSystem';
if bdIsLoaded(modelName)
    close_system(modelName, 0);
end
new_system(modelName);
open_system(modelName);

%% Time and input data
t = (0:1:24)';  
irradiance = [0 0 0 0 50 150 300 500 600 800 900 1000 900 800 600 400 200 100 50 20 0 0 0 0 0]';
wind_speed = [3 3 3.5 3.5 4 4 5 6 7 8 10 11 12 12 11 10 9 7 6 5 4 4 3.5 3 3]';

assignin('base','irradiance',[t irradiance]);
assignin('base','wind_speed',[t wind_speed]);

% (Remaining block creation and connections as per the script)
