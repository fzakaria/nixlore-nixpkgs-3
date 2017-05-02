From: "bugworm" <bugworm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: Borderlands 2 crashes when trying to download hotfix
Date: Tue, 02 May 2017 17:30:07 +0000
Message-ID: <25443.c298704529@nixpkgs.nixlore.dev>
In-Reply-To: <25443@nixpkgs.nixlore.dev>
References: <25443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25443#issuecomment-298704529
X-GitHub-Login: bugworm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

steam logs
```cp: cannot create regular file '/home/bugworm/.local/share/Steam/bootstrap.tar.xz': Permission denied
Running Steam on nixos 17.03.1082.4aab5c5798 64-bit
STEAM_RUNTIME has been set by the user to: /steamrt
Installing breakpad exception handler for appid(steam)/version(1493162727)
Installing breakpad exception handler for appid(steam)/version(1493162727)
Installing breakpad exception handler for appid(steam)/version(1493162727)
Fontconfig error: "/etc/fonts//conf.d/10-scale-bitmap-fonts.conf", line 70: non-double matrix element
Fontconfig error: "/etc/fonts//conf.d/10-scale-bitmap-fonts.conf", line 70: non-double matrix element
Fontconfig warning: "/etc/fonts//conf.d/10-scale-bitmap-fonts.conf", line 78: saw unknown, expected number
Installing breakpad exception handler for appid(steam)/version(1493162727)
Installing breakpad exception handler for appid(steam)/version(1493162727)
Installing breakpad exception handler for appid(steam)/version(1493162727)
Installing breakpad exception handler for appid(steam)/version(1493162727)
Installing breakpad exception handler for appid(steam)/version(1493162727)
Installing breakpad exception handler for appid(steam)/version(1493162727)
Installing breakpad exception handler for appid(steam)/version(1493162727)
Installing breakpad exception handler for appid(steam)/version(1493162727)
Installing breakpad exception handler for appid(steam)/version(1493162727)
Installing breakpad exception handler for appid(steam)/version(1493162727)

** (steam:2794): WARNING **: Unknown device type 14

** (steam:2794): WARNING **: Could not create object for /org/freedesktop/NetworkManager/Devices/0: unknown object type

** (steam:2794): WARNING **: Ignoring invalid property 'secondaries'

** (steam:2794): WARNING **: Ignoring invalid property 'route-data'

** (steam:2794): WARNING **: Ignoring invalid property 'address-data'

** (steam:2794): WARNING **: Ignoring invalid property 'route-data'

** (steam:2794): WARNING **: Ignoring invalid property 'address-data'

** (steam:2794): WARNING **: Ignoring invalid property 'secondaries'

** (steam:2794): WARNING **: Ignoring invalid property 'autoconnect-priority'

** (steam:2794): WARNING **: Ignoring invalid property 'route-data'

** (steam:2794): WARNING **: Ignoring invalid property 'address-data'

** (steam:2794): WARNING **: Ignoring invalid property 'route-data'

** (steam:2794): WARNING **: Ignoring invalid property 'address-data'

** (steam:2794): WARNING **: Ignoring invalid property 'secondaries'

** (steam:2794): WARNING **: Ignoring invalid property 'route-data'

** (steam:2794): WARNING **: Ignoring invalid property 'address-data'

** (steam:2794): WARNING **: Ignoring invalid property 'route-data'

** (steam:2794): WARNING **: Ignoring invalid property 'address-data'

** (steam:2794): WARNING **: Ignoring invalid property 'secondaries'

** (steam:2794): WARNING **: Ignoring invalid property 'autoconnect-priority'

** (steam:2794): WARNING **: Ignoring invalid property 'route-data'

** (steam:2794): WARNING **: Ignoring invalid property 'address-data'

** (steam:2794): WARNING **: Ignoring invalid property 'route-data'

** (steam:2794): WARNING **: Ignoring invalid property 'address-data'
Installing breakpad exception handler for appid(steam)/version(1493162727)
Generating new string page texture 2: 48x256, total string texture memory is 49.15 KB
Generating new string page texture 3: 256x256, total string texture memory is 311.30 KB
Installing breakpad exception handler for appid(steam)/version(1493162727)
/run/current-system/sw/share/themes/Breeze-Dark/gtk-2.0/widgets/entry:70: error: unexpected identifier `direction', expected character `}'

(steam:2794): Gtk-WARNING **: Unable to locate theme engine in module_path: "adwaita",
/run/current-system/sw/share/themes/Breeze-Dark/gtk-2.0/widgets/styles:36: error: invalid string constant "combobox_entry", expected valid string constant
Installing breakpad exception handler for appid(steam)/version(1493162727)
roaming config store loaded successfully - 1323 bytes.
migrating temporary roaming config store
Installing breakpad exception handler for appid(steam)/version(1493162727)
Fontconfig error: "/etc/fonts//conf.d/10-scale-bitmap-fonts.conf", line 70: non-double matrix element
Fontconfig error: "/etc/fonts//conf.d/10-scale-bitmap-fonts.conf", line 70: non-double matrix element
Fontconfig warning: "/etc/fonts//conf.d/10-scale-bitmap-fonts.conf", line 78: saw unknown, expected number
Failed to init SteamVR because it isn't installed
ExecCommandLine: ""/home/bugworm/.local/share/Steam/ubuntu12_32/steam" "
Installing breakpad exception handler for appid(steam)/version(1493162727)
System startup time: 4.44 seconds
Generating new string page texture 74: 1024x256, total string texture memory is 1.36 MB
Generating new string page texture 75: 128x256, total string texture memory is 131.07 KB
Generating new string page texture 76: 128x256, total string texture memory is 1.49 MB
Generating new string page texture 77: 64x256, total string texture memory is 1.56 MB
Generating new string page texture 78: 8x256, total string texture memory is 1.56 MB
Generating new string page texture 79: 32x256, total string texture memory is 1.60 MB

(steam:2794): LIBDBUSMENU-GLIB-WARNING **: Trying to remove a child that doesn't believe we're it's parent.

(steam:2794): LIBDBUSMENU-GLIB-WARNING **: Trying to remove a child that doesn't believe we're it's parent.

(steam:2794): LIBDBUSMENU-GLIB-WARNING **: Trying to remove a child that doesn't believe we're it's parent.

(steam:2794): LIBDBUSMENU-GLIB-WARNING **: Trying to remove a child that doesn't believe we're it's parent.

(steam:2794): LIBDBUSMENU-GLIB-WARNING **: Trying to remove a child that doesn't believe we're it's parent.

(steam:2794): LIBDBUSMENU-GLIB-WARNING **: Trying to remove a child that doesn't believe we're it's parent.

(steam:2794): LIBDBUSMENU-GLIB-WARNING **: Trying to remove a child that doesn't believe we're it's parent.

(steam:2794): LIBDBUSMENU-GLIB-WARNING **: Trying to remove a child that doesn't believe we're it's parent.

(steam:2794): LIBDBUSMENU-GLIB-WARNING **: Trying to remove a child that doesn't believe we're it's parent.

(steam:2794): LIBDBUSMENU-GLIB-WARNING **: Trying to remove a child that doesn't believe we're it's parent.

(steam:2794): LIBDBUSMENU-GLIB-WARNING **: Trying to remove a child that doesn't believe we're it's parent.

(steam:2794): LIBDBUSMENU-GLIB-WARNING **: Trying to remove a child that doesn't believe we're it's parent.

(steam:2794): LIBDBUSMENU-GLIB-WARNING **: Trying to remove a child that doesn't believe we're it's parent.

(steam:2794): LIBDBUSMENU-GLIB-WARNING **: Trying to remove a child that doesn't believe we're it's parent.

(steam:2794): LIBDBUSMENU-GLIB-WARNING **: Trying to remove a child that doesn't believe we're it's parent.

(steam:2794): LIBDBUSMENU-GLIB-WARNING **: Trying to remove a child that doesn't believe we're it's parent.

(steam:2794): LIBDBUSMENU-GLIB-WARNING **: Trying to remove a child that doesn't believe we're it's parent.

(steam:2794): LIBDBUSMENU-GLIB-WARNING **: Trying to remove a child that doesn't believe we're it's parent.

(steam:2794): LIBDBUSMENU-GLIB-WARNING **: Trying to remove a child that doesn't believe we're it's parent.

(steam:2794): LIBDBUSMENU-GLIB-WARNING **: Trying to remove a child that doesn't believe we're it's parent.

(steam:2794): LIBDBUSMENU-GLIB-WARNING **: Trying to remove a child that doesn't believe we're it's parent.
Generating new string page texture 88: 128x256, total string texture memory is 1.73 MB
Generating new string page texture 90: 256x256, total string texture memory is 1.99 MB
Generating new string page texture 118: 384x256, total string texture memory is 2.38 MB
Game update: AppID 49520 "Borderlands 2", ProcID 2856, IP 0.0.0.0:0
>>> Adding process 2856 for game ID 49520
ERROR: ld.so: object '/home/bugworm/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/bugworm/.local/share/Steam/ubuntu12_64/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS64): ignored.
/home/bugworm/.local/share/Steam/steamapps/common/Borderlands 2/./Borderlands2: /steamrt/i386/lib/i386-linux-gnu/libdbus-1.so.3: no version information available (required by /steamrt/i386/lib/libpulse.so.0)
/home/bugworm/.local/share/Steam/steamapps/common/Borderlands 2/./Borderlands2: /steamrt/i386/lib/i386-linux-gnu/libdbus-1.so.3: no version information available (required by /nix/store/3h9x3ya9cbwm53hjj177gwzfszxbibkj-libpulseaudio-10.0/lib/pulseaudio/libpulsecommon-10.0.so)
>>> Adding process 2857 for game ID 49520

(steam:2794): LIBDBUSMENU-GLIB-WARNING **: Trying to remove a child that doesn't believe we're it's parent.

(steam:2794): LIBDBUSMENU-GLIB-WARNING **: Trying to remove a child that doesn't believe we're it's parent.

(steam:2794): LIBDBUSMENU-GLIB-WARNING **: Trying to remove a child that doesn't believe we're it's parent.

(steam:2794): LIBDBUSMENU-GLIB-WARNING **: Trying to remove a child that doesn't believe we're it's parent.

(steam:2794): LIBDBUSMENU-GLIB-WARNING **: Trying to remove a child that doesn't believe we're it's parent.

(steam:2794): LIBDBUSMENU-GLIB-WARNING **: Trying to remove a child that doesn't believe we're it's parent.

(steam:2794): LIBDBUSMENU-GLIB-WARNING **: Trying to remove a child that doesn't believe we're it's parent.

(steam:2794): LIBDBUSMENU-GLIB-WARNING **: Trying to remove a child that doesn't believe we're it's parent.

(steam:2794): LIBDBUSMENU-GLIB-WARNING **: Trying to remove a child that doesn't believe we're it's parent.

(steam:2794): LIBDBUSMENU-GLIB-WARNING **: Trying to remove a child that doesn't believe we're it's parent.

(steam:2794): LIBDBUSMENU-GLIB-WARNING **: Trying to remove a child that doesn't believe we're it's parent.

(steam:2794): LIBDBUSMENU-GLIB-WARNING **: Trying to remove a child that doesn't believe we're it's parent.

(steam:2794): LIBDBUSMENU-GLIB-WARNING **: Trying to remove a child that doesn't believe we're it's parent.

(steam:2794): LIBDBUSMENU-GLIB-WARNING **: Trying to remove a child that doesn't believe we're it's parent.

(steam:2794): LIBDBUSMENU-GLIB-WARNING **: Trying to remove a child that doesn't believe we're it's parent.

(steam:2794): LIBDBUSMENU-GLIB-WARNING **: Trying to remove a child that doesn't believe we're it's parent.

(steam:2794): LIBDBUSMENU-GLIB-WARNING **: Trying to remove a child that doesn't believe we're it's parent.

(steam:2794): LIBDBUSMENU-GLIB-WARNING **: Trying to remove a child that doesn't believe we're it's parent.

(steam:2794): LIBDBUSMENU-GLIB-WARNING **: Trying to remove a child that doesn't believe we're it's parent.

(steam:2794): LIBDBUSMENU-GLIB-WARNING **: Trying to remove a child that doesn't believe we're it's parent.

(steam:2794): LIBDBUSMENU-GLIB-WARNING **: Trying to remove a child that doesn't believe we're it's parent.
Setting breakpad minidump AppID = 49520
Steam_SetMinidumpSteamID:  Caching Steam ID:  76561198040972398 [API loaded no]
ERROR: ld.so: object '/home/bugworm/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/bugworm/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/bugworm/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
lspci: error while loading shared libraries: libGL.so.1: cannot open shared object file: No such file or directory
>>> Adding process 2859 for game ID 49520
ERROR: ld.so: object '/home/bugworm/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/bugworm/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/bugworm/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
lspci: error while loading shared libraries: libGL.so.1: cannot open shared object file: No such file or directory
>>> Adding process 2866 for game ID 49520
Installing breakpad exception handler for appid(gameoverlayui)/version(20170425224519)
Installing breakpad exception handler for appid(gameoverlayui)/version(1.0)
Installing breakpad exception handler for appid(gameoverlayui)/version(1.0)
Fontconfig error: "/etc/fonts//conf.d/10-scale-bitmap-fonts.conf", line 70: non-double matrix element
Fontconfig error: "/etc/fonts//conf.d/10-scale-bitmap-fonts.conf", line 70: non-double matrix element
Fontconfig warning: "/etc/fonts//conf.d/10-scale-bitmap-fonts.conf", line 78: saw unknown, expected number
Installing breakpad exception handler for appid(gameoverlayui)/version(1.0)
Generating new string page texture 132: 256x256, total string texture memory is 393.22 KB
Generating new string page texture 133: 128x256, total string texture memory is 2.51 MB
Game removed: AppID 49520 "Borderlands 2", ProcID 2857 
No cached sticky mapping in ActivateActionSet.
```
