From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pick-colour-picker: icon missing
Date: Tue, 26 May 2020 15:51:23 +0000
Message-ID: <78484.c634112433@nixpkgs.nixlore.dev>
In-Reply-To: <78484@nixpkgs.nixlore.dev>
References: <78484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78484#issuecomment-634112433
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my system:

```
[davidak@nixos:~]$ echo $XDG_DATA_DIRS | sed 's/:/\n/g'
/nix/store/r83h6pbqanjmj52asvddnmd3rj3lqv85-elementary-terminal-5.5.2/share
/nix/store/8pygfc7lj4ha9lqrwmnz1mqxw8mxif91-gtk+3-3.24.13/share/gsettings-schemas/gtk+3-3.24.13
/nix/store/7k46faqlr4gffdyksffrhllp9vav95i5-gsettings-desktop-schemas-3.34.0/share/gsettings-schemas/gsettings-desktop-schemas-3.34.0
/nix/store/8pygfc7lj4ha9lqrwmnz1mqxw8mxif91-gtk+3-3.24.13/share/gsettings-schemas/gtk+3-3.24.13
/nix/store/7k46faqlr4gffdyksffrhllp9vav95i5-gsettings-desktop-schemas-3.34.0/share/gsettings-schemas/gsettings-desktop-schemas-3.34.0
/nix/store/r83h6pbqanjmj52asvddnmd3rj3lqv85-elementary-terminal-5.5.2/share/gsettings-schemas/elementary-terminal-5.5.2
/nix/store/8pygfc7lj4ha9lqrwmnz1mqxw8mxif91-gtk+3-3.24.13/share
/nix/store/zsgxlrvvxgidrqxfc7bpd8jj1jd1yhk1-elementary-icon-theme-5.2.0/share
/nix/store/sawis0vr4nl10rmywv7l7dd3ckk8dzzb-hicolor-icon-theme-0.17/share
/nix/store/x05pg0pz44jb4kvfsmlziayx6qcq07x4-granite-5.3.1/share
/nix/store/gaf8cpbad72gc7phr39x0zdaw3fx21aa-cups-2.3.3/share
/nix/store/8pygfc7lj4ha9lqrwmnz1mqxw8mxif91-gtk+3-3.24.13/share
/nix/store/zsgxlrvvxgidrqxfc7bpd8jj1jd1yhk1-elementary-icon-theme-5.2.0/share
/nix/store/sawis0vr4nl10rmywv7l7dd3ckk8dzzb-hicolor-icon-theme-0.17/share
/nix/store/x05pg0pz44jb4kvfsmlziayx6qcq07x4-granite-5.3.1/share
/nix/store/gaf8cpbad72gc7phr39x0zdaw3fx21aa-cups-2.3.3/share
/nix/store/sy1frpj8d21kyqrsnwixsmy4d7q0idag-elementary-dock-unstable-2020-02-28/share
/nix/store/8pygfc7lj4ha9lqrwmnz1mqxw8mxif91-gtk+3-3.24.13/share/gsettings-schemas/gtk+3-3.24.13
/nix/store/7k46faqlr4gffdyksffrhllp9vav95i5-gsettings-desktop-schemas-3.34.0/share/gsettings-schemas/gsettings-desktop-schemas-3.34.0
/nix/store/8pygfc7lj4ha9lqrwmnz1mqxw8mxif91-gtk+3-3.24.13/share/gsettings-schemas/gtk+3-3.24.13
/nix/store/7k46faqlr4gffdyksffrhllp9vav95i5-gsettings-desktop-schemas-3.34.0/share/gsettings-schemas/gsettings-desktop-schemas-3.34.0
/nix/store/sy1frpj8d21kyqrsnwixsmy4d7q0idag-elementary-dock-unstable-2020-02-28/share/gsettings-schemas/elementary-dock-unstable-2020-02-28
/nix/store/rlsg858xy4bjn5y7g97nwnl0whzlqq58-elementary-session-settings-5.0.3/share
/home/davidak/.nix-profile/share
/etc/profiles/per-user/davidak/share
/nix/var/nix/profiles/default/share
/run/current-system/sw/share
/nix/store/gsq1nqc444yrxp2lpmmvf3sci9d9vg33-pantheon-agent-geoclue2-1.0.4/share/gsettings-schemas/pantheon-agent-geoclue2-1.0.4
/nix/store/ycdig389kh1pzknhwl9lfgzmrxq46qd1-gnome-session-3.34.2/share
/nix/store/7k46faqlr4gffdyksffrhllp9vav95i5-gsettings-desktop-schemas-3.34.0/share/gsettings-schemas/gsettings-desktop-schemas-3.34.0
/nix/store/7k46faqlr4gffdyksffrhllp9vav95i5-gsettings-desktop-schemas-3.34.0/share/gsettings-schemas/gsettings-desktop-schemas-3.34.0
/nix/store/8pygfc7lj4ha9lqrwmnz1mqxw8mxif91-gtk+3-3.24.13/share/gsettings-schemas/gtk+3-3.24.13
/nix/store/8pygfc7lj4ha9lqrwmnz1mqxw8mxif91-gtk+3-3.24.13/share/gsettings-schemas/gtk+3-3.24.13
/nix/store/m8b41yjr2ws8r0ajbmv76bx1lj22wjgj-gnome-settings-daemon-3.34.2/share/gsettings-schemas/gnome-settings-daemon-3.34.2
/nix/store/m8b41yjr2ws8r0ajbmv76bx1lj22wjgj-gnome-settings-daemon-3.34.2/share/gsettings-schemas/gnome-settings-daemon-3.34.2
/nix/store/7k46faqlr4gffdyksffrhllp9vav95i5-gsettings-desktop-schemas-3.34.0/share/gsettings-schemas/gsettings-desktop-schemas-3.34.0
/nix/store/7k46faqlr4gffdyksffrhllp9vav95i5-gsettings-desktop-schemas-3.34.0/share/gsettings-schemas/gsettings-desktop-schemas-3.34.0
/nix/store/8pygfc7lj4ha9lqrwmnz1mqxw8mxif91-gtk+3-3.24.13/share/gsettings-schemas/gtk+3-3.24.13
/nix/store/8pygfc7lj4ha9lqrwmnz1mqxw8mxif91-gtk+3-3.24.13/share/gsettings-schemas/gtk+3-3.24.13
/nix/store/m8b41yjr2ws8r0ajbmv76bx1lj22wjgj-gnome-settings-daemon-3.34.2/share/gsettings-schemas/gnome-settings-daemon-3.34.2
/nix/store/m8b41yjr2ws8r0ajbmv76bx1lj22wjgj-gnome-settings-daemon-3.34.2/share/gsettings-schemas/gnome-settings-daemon-3.34.2
/nix/store/ycdig389kh1pzknhwl9lfgzmrxq46qd1-gnome-session-3.34.2/share/gsettings-schemas/gnome-session-3.34.2
/nix/store/ycdig389kh1pzknhwl9lfgzmrxq46qd1-gnome-session-3.34.2/share/gsettings-schemas/gnome-session-3.34.2
/nix/store/a0ylbfr77ykpmvl92fyjwfz5ibqhzl9y-gnome-shell-3.34.4/share
```

```
[davidak@nixos:~]$ ls -l /run/current-system/sw/share/icons
total 16
dr-xr-xr-x  2 root root 4096 Jan  1  1970 Adwaita
lrwxrwxrwx  1 root root   94 Jan  1  1970 elementary -> /nix/store/zsgxlrvvxgidrqxfc7bpd8jj1jd1yhk1-elementary-icon-theme-5.2.0/share/icons/elementary
dr-xr-xr-x 23 root root 4096 Jan  1  1970 hicolor
dr-xr-xr-x  3 root root 4096 Jan  1  1970 HighContrast
```

No `breeze-icons` but it still works. And that should also be accessible in nix shell, but packages should also work in pure shell.
