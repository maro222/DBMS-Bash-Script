# DBMS-Bash-Script
This is the ITI Bash project which is mimicing the DBMS software in very basic way


Th e project is in folder project whic has :
1) main.sh file which is the full project script
2) DBMS directory which will be the DBMS software
3) inside DBMS will be the databases (other directories)
4) inside each database its tables and metadata file wich will have data about primary key and other constraints if needed


  ### note : GUI file is the project with GUI and w-gui is the project without gui on terminal


-------------
## handling Zenity scale and color
Zenity uses GTK (usually GTK3) for rendering. You can set environment variables before running your script to affect window appearance.
```bash
export GTK_THEME=Adwaita:dark   # change theme
export GDK_SCALE=1              # scale factor
export GDK_DPI_SCALE=1          # dpi scaling
```
However, GTK doesn’t provide a direct “default window size”, so this only affects general scaling and fonts. It won’t force all Zenity windows to a specific width/height.


2. Using a wrapper script / alias
You can create a wrapper for Zenity that injects size options automatically:

Example: Wrapper
```bash
#!/bin/bash
# /usr/local/bin/zenity-fixed
/usr/bin/zenity "$@" --width=600 --height=400
```

Make it executable:
```bash
sudo chmod +x /usr/local/bin/zenity-fixed
```


Then, 
```bash
alias zenity='/usr/local/bin/zenity-fixed'
```

Now all Zenity calls automatically get --width and --height without modifying your script.
