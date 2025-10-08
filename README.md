# \# 🌊 Flutter Liquid Splash (System Theme Edition)

# 

# A \*\*smooth, sine-wave liquid splash animation\*\* built in Flutter — adapts automatically to \*\*light/dark mode\*\*.  

# Perfect for intro screens, or as a creative demo for YouTube shorts 💧

# 

# ---

# 

# \## 🎬 Demo

# \*(Short animation demo used in the YouTube short)\*  

# <p align="center">

# &nbsp; <img src="https://github.com/jaydiprpatel/flutter-liquid-splash-screen/assets/demo.gif" width="280"/>

# </p>

# 

# ---

# 

# \## ✨ Features

# \- 🌀 Sine-wave liquid motion (smooth + realistic)

# \- 🌗 System theme support (auto light/dark)

# \- 💡 Light gradient background with soft glowing rings

# \- 🔄 No external packages — pure Flutter

# \- ⚡ Clean code, ready to reuse for splash or background effects

# 

# ---

# 

# \## 🧩 Code Highlight

# ```dart

# \_controller = AnimationController(

# &nbsp; vsync: this,

# &nbsp; duration: const Duration(seconds: 6),

# )..repeat();

# 

# final bool isDark = Theme.of(context).brightness == Brightness.dark;



