From: "yochai" <yochai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kde5 fails on 15.09
Date: Sat, 29 Aug 2015 13:06:36 +0000
Message-ID: <9522.c135983913@nixpkgs.nixlore.dev>
In-Reply-To: <9522@nixpkgs.nixlore.dev>
References: <9522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9522#issuecomment-135983913
X-GitHub-Login: yochai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Included is the ~/.xsession-errors of the test user.
```
+ rm -fv /home/test/.cache/icon-cache.kcache
+ '[' -e /home/test/.config/Trolltech.conf ']'
+ test x = x--failsafe
+ trap 'echo GOT SIGHUP' HUP
+ unset DYLD_FORCE_FLAT_NAMESPACE
+ /nix/store/xqkckrr3lgkcjwr56wfg6dcq483a1ja7-plasma-workspace-5.3.2/bin/kcheckrunning
+ kcheckrunning_result=1
+ test 1 -eq 0
+ test 1 -eq 2
++ /nix/store/491av6gnrw6rv9syl6kzv74gw7pzh80d-qttools-5.4.2/bin/qtpaths --writable-path GenericConfigLocation
+ configDir=/home/test/.config
+ mkdir -p /home/test/.config
+ cat
+ plasmalocalerc=/home/test/.config/plasma-localerc
+ test -f /home/test/.config/plasma-localerc
+ cat
+ exportformatssettings=/home/test/.config/plasma-locale-settings.sh
+ test -f /home/test/.config/plasma-locale-settings.sh
+ kdeglobalsfile=/home/test/.config/kdeglobals
+ test -f /home/test/.config/kdeglobals
+ cat
+ /nix/store/xqkckrr3lgkcjwr56wfg6dcq483a1ja7-plasma-workspace-5.3.2/bin/kstartupconfig5
+ returncode=0
+ test 0 -ne 0
+ '[' -r /home/test/.config/startupconfig ']'
+ . /home/test/.config/startupconfig
++ kcminputrc_mouse_cursortheme=breeze_cursors
++ kcminputrc_mouse_cursorsize=
++ ksplashrc_ksplash_theme=Breeze
++ ksplashrc_ksplash_engine=KSplashQML
++ kdeglobals_kscreen_scalefactor=1
++ kcmfonts_general_forcefontdpi=0
++ echo /home/test/.nix-profile/share:/nix/var/nix/profiles/default/share:/run/current-system/sw/share
++ /nix/store/p48nbf29nkv54vbvwqfqccwym58zf6bb-coreutils-8.24/bin/tr : '\n'
++ /nix/store/5i5salk61869jjac0mgvj4n4agg2k2q0-gnused-4.2.2/bin/sed 's,$,/icons,g'
++ /nix/store/p48nbf29nkv54vbvwqfqccwym58zf6bb-coreutils-8.24/bin/tr '\n' :
+ XCURSOR_PATH=/home/test/.icons:/home/test/.nix-profile/share/icons:/nix/var/nix/profiles/default/share/icons:/run/current-system/sw/share/icons:
+ export XCURSOR_PATH
+ test -n breeze_cursors -o -n ''
+ /nix/store/kbzbsrhskkbylgwwy4sbqa2r5j4js7gw-kde-workspace-4.11.21/bin/kapplymousetheme breeze_cursors ''
+ test 0 -eq 10
+ test -n breeze_cursors
+ XCURSOR_THEME=breeze_cursors
+ export XCURSOR_THEME
+ test -n ''
+ /nix/store/jm2b2rwjckw6pn6kqp9xslpg10wzaiq3-xsetroot-1.1.0/bin/xsetroot -cursor_name left_ptr
+ dl=
+ unset DESKTOP_LOCKED
+ test -z unix:abstract=/tmp/dbus-eexiA90RQr,guid=f5b3c3398d00a0c8aa9d972a55e1ab70
+ /nix/store/491av6gnrw6rv9syl6kzv74gw7pzh80d-qttools-5.4.2/bin/qdbus
+ :
+ ksplash_pid=
+ test -z ''
+ case "$ksplashrc_ksplash_engine" in
++ /nix/store/xqkckrr3lgkcjwr56wfg6dcq483a1ja7-plasma-workspace-5.3.2/bin/ksplashqml Breeze --pid
+ ksplash_pid=4529
++ /nix/store/491av6gnrw6rv9syl6kzv74gw7pzh80d-qttools-5.4.2/bin/qtpaths --paths GenericConfigLocation
++ tr : '\n'
++ /nix/store/5i5salk61869jjac0mgvj4n4agg2k2q0-gnused-4.2.2/bin/sed 's,$,/plasma-workspace,g'
+ scriptpath='/home/test/.config/plasma-workspace
/home/test/.nix-profile/etc/xdg/plasma-workspace
/nix/var/nix/profiles/default/etc/xdg/plasma-workspace
/run/current-system/sw/etc/xdg/plasma-workspace'
++ echo /home/test/.config/plasma-workspace /home/test/.nix-profile/etc/xdg/plasma-workspace /nix/var/nix/profiles/default/etc/xdg/plasma-workspace /run/current-system/sw/etc/xdg/plasma-workspace
+ for prefix in '`echo $scriptpath`'
+ for file in '"$prefix"/env/*.sh'
+ test -r '/home/test/.config/plasma-workspace/env/*.sh'
+ for prefix in '`echo $scriptpath`'
+ for file in '"$prefix"/env/*.sh'
+ test -r '/home/test/.nix-profile/etc/xdg/plasma-workspace/env/*.sh'
+ for prefix in '`echo $scriptpath`'
+ for file in '"$prefix"/env/*.sh'
+ test -r '/nix/var/nix/profiles/default/etc/xdg/plasma-workspace/env/*.sh'
+ for prefix in '`echo $scriptpath`'
+ for file in '"$prefix"/env/*.sh'
+ test -r '/run/current-system/sw/etc/xdg/plasma-workspace/env/*.sh'
++ /nix/store/491av6gnrw6rv9syl6kzv74gw7pzh80d-qttools-5.4.2/bin/qtpaths --plugin-dir
+ QT_PLUGIN_PATH=/home/test/.nix-profile/lib/qt4/plugins:/home/test/.nix-profile/lib/kde4/plugins:/home/test/.nix-profile/lib/qt5/plugins:/nix/var/nix/profiles/default/lib/qt4/plugins:/nix/var/nix/profiles/default/lib/kde4/plugins:/nix/var/nix/profiles/default/lib/qt5/plugins:/run/current-system/sw/lib/qt4/plugins:/run/current-system/sw/lib/kde4/plugins:/run/current-system/sw/lib/qt5/plugins:/nix/store/i9lh8f5klqb3x8sfm94x9l9d9lp244d9-qtbase-5.4.2/lib/qt5/plugins
+ QT_PLUGIN_PATH=/home/test/.nix-profile/lib/qt4/plugins:/home/test/.nix-profile/lib/kde4/plugins:/home/test/.nix-profile/lib/qt5/plugins:/nix/var/nix/profiles/default/lib/qt4/plugins:/nix/var/nix/profiles/default/lib/kde4/plugins:/nix/var/nix/profiles/default/lib/qt5/plugins:/run/current-system/sw/lib/qt4/plugins:/run/current-system/sw/lib/kde4/plugins:/run/current-system/sw/lib/qt5/plugins:/nix/store/i9lh8f5klqb3x8sfm94x9l9d9lp244d9-qtbase-5.4.2/lib/qt5/plugins:/lib/kde5/plugins/
+ export QT_PLUGIN_PATH
+ usr_odir=/home/test/.fonts/kde-override
+ usr_fdir=/home/test/.fonts
+ test -n /home/test/.nix-profile:/nix/var/nix/profiles/default:/run/current-system/sw
++ echo /home/test/.nix-profile:/nix/var/nix/profiles/default:/run/current-system/sw
++ /nix/store/5i5salk61869jjac0mgvj4n4agg2k2q0-gnused-4.2.2/bin/sed -e 's/:.*//'
+ kdedirs_first=/home/test/.nix-profile
+ sys_odir=/home/test/.nix-profile/share/fonts/override
+ sys_fdir=/home/test/.nix-profile/share/fonts
+ test -d /home/test/.nix-profile/share/fonts/override
+ test -d /home/test/.fonts/kde-override
+ test -d /home/test/.fonts
+ test -d /home/test/.nix-profile/share/fonts
+ /nix/store/l9q32y3mvz07381qka6zh6ars00863m5-xset-1.2.3/bin/xset fp rehash
+ test -n ''
+ GS_LIB=/home/test/.fonts
+ export GS_LIB
+ echo 'startkde: Starting up...'
startkde: Starting up...
+ KDE_FULL_SESSION=true
+ export KDE_FULL_SESSION
+ /nix/store/bl3537xph6cvr4iga2gzflj4lj2f2kj6-xprop-1.2.2/bin/xprop -root -f KDE_FULL_SESSION 8t -set KDE_FULL_SESSION true
+ KDE_SESSION_VERSION=5
+ export KDE_SESSION_VERSION
+ /nix/store/bl3537xph6cvr4iga2gzflj4lj2f2kj6-xprop-1.2.2/bin/xprop -root -f KDE_SESSION_VERSION 32c -set KDE_SESSION_VERSION 5
++ id -ru
+ KDE_SESSION_UID=1002
+ export KDE_SESSION_UID
+ XDG_CURRENT_DESKTOP=KDE
+ export XDG_CURRENT_DESKTOP
+ test -n ''
+ /nix/store/xqkckrr3lgkcjwr56wfg6dcq483a1ja7-plasma-workspace-5.3.2/lib/libexec/ksyncdbusenv
+ test 0 -ne 0
+ LD_BIND_NOW=true
+ /nix/store/h92nn8c3nlr86b13y55k7fjksfqprml1-kinit-5.10.0/lib/libexec/kf5/start_kdeinit_wrapper --kded +kcminit_startup
Connecting to deprecated signal QDBusConnectionInterface::serviceOwnerChanged(QString,QString,QString)
kf5.kinit.klauncher: "/run/current-system/sw/bin/kbuildsycoca5" (pid 4562) up and running.
kbuildsycoca5 running...
kf5.kservice.sycoca: Trying to open ksycoca from "/home/test/.cache/ksycoca5"
kf5.kservice.sycoca: Trying to open global ksycoca from  "/home/test/.local/share/kservices5/ksycoca5"
kf5.kservice.sycoca: Trying to open ksycoca from "/home/test/.cache/ksycoca5"
kf5.kservice.sycoca: Trying to open global ksycoca from  "/home/test/.local/share/kservices5/ksycoca5"
kf5.kservice.sycoca: Trying to open ksycoca from "/home/test/.cache/ksycoca5"
kf5.kservice.sycoca: Trying to open global ksycoca from  "/home/test/.local/share/kservices5/ksycoca5"
Recreating ksycoca file ("/home/test/.cache/ksycoca5", version 300)
Menu "applications-kmenuedit.menu" not found.
Saving
Emitting notifyDatabaseChanged ("services", "servicetypes", "xdgdata-mime", "apps")
kf5.kservice.sycoca: Trying to open ksycoca from "/home/test/.cache/ksycoca5"
kf5.kded: kded module "kded_baloosearch_kio" still uses .desktop files ("kded/baloosearchfolderupdater.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "desktopnotifier" still uses .desktop files ("kded/desktopnotifier.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "ktimezoned" still uses .desktop files ("kded/ktimezoned.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "khotkeys" still uses .desktop files ("kded/khotkeys.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "recentdocumentsnotifier" still uses .desktop files ("kded/recentdocumentsnotifier.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "networkstatus" still uses .desktop files ("kded/networkstatus.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "proxyscout" has already been found using JSON metadata, please don't install the now unneeded .desktop file ("kded/proxyscout.desktop").
kf5.kded: kded module "printmanager" still uses .desktop files ("kded/printmanager.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "networkwatcher" still uses .desktop files ("kded/networkwatcher.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "keyboard" still uses .desktop files ("kded/keyboard.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "kmixd" still uses .desktop files ("kded/kmixd.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "touchpad" still uses .desktop files ("kded/touchpad.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "freespacenotifier" still uses .desktop files ("kded/freespacenotifier.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "kscreen" still uses .desktop files ("kded/kscreen.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "soliduiserver" still uses .desktop files ("kded/soliduiserver.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "remotedirnotify" still uses .desktop files ("kded/remotedirnotify.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "powerdevil" still uses .desktop files ("kded/powerdevil.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "platformstatus" still uses .desktop files ("kded/platformstatus.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "networkmanagement" still uses .desktop files ("kded/networkmanagement.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "solidautoeject" still uses .desktop files ("kded/solidautoeject.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "appmenu" still uses .desktop files ("kded/appmenu.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "ksysguard" still uses .desktop files ("kded/ksysguard.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "statusnotifierwatcher" still uses .desktop files ("kded/statusnotifierwatcher.desktop"). Please port it to JSON metadata.
kf5.kded: Successfully loaded module "bluedevil"
kf5.kded: Successfully loaded module "kded_baloosearch_kio"
kf5.kded: found kded module "printmanager" by prepending 'kded_' to the library path, please fix your metadata.
kf5.kded: Successfully loaded module "printmanager"
kf5.kded: found kded module "kscreen" by prepending 'kded_' to the library path, please fix your metadata.
kf5.kded: Successfully loaded module "kscreen"
kf5.kded: found kded module "powerdevil" by prepending 'kded_' to the library path, please fix your metadata.
kf5.kded: Successfully loaded module "powerdevil"
kf5.kded: found kded module "networkmanagement" by prepending 'kded_' to the library path, please fix your metadata.
kf5.kded: Successfully loaded module "networkmanagement"
kf5.kded: found kded module "ksysguard" by prepending 'kded_' to the library path, please fix your metadata.
kf5.kded: Successfully loaded module "ksysguard"
kf5.kded: found kded module "statusnotifierwatcher" by prepending 'kded_' to the library path, please fix your metadata.
kf5.kded: Successfully loaded module "statusnotifierwatcher"
kf5.kservice.sycoca: Trying to open ksycoca from "/home/test/.cache/ksycoca5"
kf5.kinit.klauncher: "/nix/store/ja2j2fsi65ql8k51i4ddg9risvzb01cn-kconfig-5.10.0/lib/libexec/kf5/kconf_update" (pid 4563) up and running.
2015-08-29T15:54:11 Checking update-file '/run/current-system/sw/share/kconf_update/gtkbreeze.upd' for new updates
2015-08-29T15:54:11 gtkbreeze.upd: Found new update 'GTKBreeze'
2015-08-29T15:54:11 gtkbreeze.upd:3:'Script=gtkbreeze': Script 'gtkbreeze' not found
2015-08-29T15:54:11 Checking update-file '/run/current-system/sw/share/kconf_update/kcalcrc.upd' for new updates
"Missing "Version=5", file '/run/current-system/sw/share/kconf_update/kcalcrc.upd' will be skipped."
2015-08-29T15:54:11 Checking update-file '/run/current-system/sw/share/kconf_update/kde4breeze.upd' for new updates
2015-08-29T15:54:11 kde4breeze.upd: Found new update '5.0KDE4Breeze_2'
2015-08-29T15:54:11 kde4breeze.upd:3:'Script=kde4breeze': Script 'kde4breeze' not found
2015-08-29T15:54:11 Checking update-file '/run/current-system/sw/share/kconf_update/krdb_libpathwipe.upd' for new updates
"Missing "Version=5", file '/run/current-system/sw/share/kconf_update/krdb_libpathwipe.upd' will be skipped."
2015-08-29T15:54:11 Checking update-file '/run/current-system/sw/share/kconf_update/kscreenlocker.upd' for new updates
2015-08-29T15:54:11 kscreenlocker.upd: Found new update '0.1-autolock'
2015-08-29T15:54:11 kscreenlocker.upd: File 'kscreenlockerrc' does not exist or empty, skipping
"Missing "Version=5", file '/run/current-system/sw/share/kconf_update/kcalcrc.upd' will be skipped."
"Missing "Version=5", file '/run/current-system/sw/share/kconf_update/krdb_libpathwipe.upd' will be skipped."
pm.kded: unable to register service to dbus
powerdevil: Loading UPower backend...
powerdevil: Success!
powerdevil: Backend loaded, loading core
powerdevil: Core loaded, initializing backend
powerdevil: Falling back to helper to get brightness
QDBusConnection: name 'org.kde.kglobalaccel' had owner '' but we thought it was ':1.8'
BlueDaemon: Already in OfflineMode
QInotifyFileSystemWatcherEngine::addPaths: inotify_add_watch failed: No such file or directory
detected kglobalaccel restarting, re-registering all shortcut keys
org.kde.kactivities.activities: Starting the KDE Activity Manager daemon QDateTime("2015-08-29 15:54:11.726 IDT Qt::LocalTime")
kf5.kservice.sycoca: Trying to open ksycoca from "/home/test/.cache/ksycoca5"
Setting the name:  "org.kde.ActivityManager.Resources.Scoring"
Creating directory:  "/home/test/.local/share/kactivitymanagerd/resources/"
kscreen: launcherDataAvailable: "org.kde.KScreen.Backend.XRandR"
kf5.kinit.klauncher: KLauncher: launching new slave "/nix/store/l92p837qci3b15bnz2ank15wz8b5iagc-system-path/lib/qt5/plugins/kf5/kio/trash.so" with protocol= "trash" args= ("trash", "local:/run/user/1002/klauncherXM4550.1.slave-socket", "local:/run/user/1002/kded5nn4552.1.slave-socket")
kf5.kinit.klauncher: "/nix/store/l92p837qci3b15bnz2ank15wz8b5iagc-system-path/lib/qt5/plugins/kf5/kio/trash.so" (pid 4583) up and running.
kf5.kinit.klauncher: "/run/current-system/sw/bin/kbuildsycoca5" (pid 4584) up and running.
Database connection:  "kactivities_db_resources_140213221083008_readwrite" 
    query_only:          QVariant(qlonglong, 0) 
    journal_mode:        QVariant(QString, "wal") 
    wal_autocheckpoint:  QVariant(qlonglong, 100) 
    synchronous:         QVariant(qlonglong, 1)
"/home/test/.local/share/Trash" created.
"/home/test/.local/share/Trash/info" created.
"/home/test/.local/share/Trash/files" created.
initialization OK, home trash dir: "/home/test/.local/share/Trash"
listdir:   QUrl( "trash:/" ) 
kbuildsycoca5 running...
kf5.kservice.sycoca: Trying to open ksycoca from "/home/test/.cache/ksycoca5"
Reusing existing ksycoca
Recreating ksycoca file ("/home/test/.cache/ksycoca5", version 300)
org.kde.kactivities.application: [   OK   ] loaded:   "Sqlite Feeder"
org.kde.kactivities.application: [   OK   ] loaded:   "Share-Like-Connect"
org.kde.kactivities.application: [   OK   ] loaded:   "Event Spy"
Setting the name:  "org.kde.ActivityManager.ActivityTemplates"
org.kde.kactivities.application: [   OK   ] loaded:   "Activity Templates"
Service started, version: 6.2.0
Tried to start an invalid action
powerdevil: org.kde.powerdevil.backlighthelper.brightnessmax failed
kscreen.kded: Config KScreen::Config(0x21cead0) is ready
kscreen.kded: PowerDevil SuspendSession action not available!
kscreen.kded: "The name org.kde.Solid.PowerManagement was not provided by any .service files"
kscreen.kded: Applying config
kscreen.kded: Calculating config ID for KScreen::Config(0x21cead0)
kscreen.kded:   Part of the Id:  "9c1ca28189357f61c79578770202ddcd"
kscreen.kded:   Config ID: "b109d7fa6c569675b32bee52420d1257"
kscreen.kded: Applying ideal config
kscreen.kded: "VGA-0"  Disabled
kscreen.kded: "DVI-D-0"  Disabled
kscreen.kded: Connected outputs:  1
kscreen: Primary output changed from KScreen::Output(Id: 448 , Name: "HDMI-0" ) ( "HDMI-0" ) to KScreen::Output(Id: 448 , Name: "HDMI-0" ) ( "HDMI-0" )
kscreen.kded: doApplyConfig()
powerdevil: current screen brightness value:  0
powerdevil: Backend is ready, KDE Power Management system initialized
Still in the time dict (i.e. deleted files) ("apps")
Menu "applications-kmenuedit.menu" not found.
XSync seems available and ready
XSync Inited
Supported, init completed
powerdevil: Session path: "/org/freedesktop/login1/session/_313"
powerdevil: ACTIVE SESSION PATH: "/org/freedesktop/login1/session/_313"
powerdevil: Current session is now active
powerdevil: fd passing available: true
powerdevil: systemd powersave events handling inhibited, descriptor: 33
powerdevil: systemd support initialized
powerdevil: Got a valid offer for  "DPMSControl"
powerdevil: Core is ready, registering various services on the bus...
powerdevil: Can't contact ck
powerdevil: We are now into activity  "39fe6b48-f410-4f24-af48-295073bda84b"
powerdevil: () ()
powerdevil: () ()
powerdevil: No batteries found, loading AC
powerdevil: Activity is not forcing a profile
powerdevil: 
powerdevil: Loading timeouts with  300000
Created alarm 8388609
Created alarm 8388613
Created alarm 8388614
powerdevil: Handle button events action could not check for screen configuration
Created alarm 8388615
Created alarm 8388616
kscreen: Primary output changed from KScreen::Output(Id: 448 , Name: "HDMI-0" ) ( "HDMI-0" ) to KScreen::Output(Id: 448 , Name: "HDMI-0" ) ( "HDMI-0" )
kscreen.kded: Config applied
kscreen.kded: Monitor for changes:  true
kscreen: Primary output changed from KScreen::Output(Id: 448 , Name: "HDMI-0" ) ( "HDMI-0" ) to KScreen::Output(Id: 448 , Name: "HDMI-0" ) ( "HDMI-0" )
Saving
kscreen: Primary output changed from KScreen::Output(Id: 448 , Name: "HDMI-0" ) ( "HDMI-0" ) to KScreen::Output(Id: 448 , Name: "HDMI-0" ) ( "HDMI-0" )
kscreen: Primary output changed from KScreen::Output(Id: 448 , Name: "HDMI-0" ) ( "HDMI-0" ) to KScreen::Output(Id: 448 , Name: "HDMI-0" ) ( "HDMI-0" )
kscreen: Requesting missing EDID for outputs (448)
kscreen: Primary output changed from KScreen::Output(Id: 448 , Name: "HDMI-0" ) ( "HDMI-0" ) to KScreen::Output(Id: 448 , Name: "HDMI-0" ) ( "HDMI-0" )
kscreen.kded: Change detected
Emitting notifyDatabaseChanged ("apps")
kf5.kservice.sycoca: Trying to open ksycoca from "/home/test/.cache/ksycoca5"
kf5.kservice.sycoca: Trying to open ksycoca from "/home/test/.cache/ksycoca5"
kf5.kded: kded module "proxyscout" has already been found using JSON metadata, please don't install the now unneeded .desktop file ("kded/proxyscout.desktop").
kf5.kded: kded module "platformstatus" still uses .desktop files ("kded/platformstatus.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "soliduiserver" still uses .desktop files ("kded/soliduiserver.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "recentdocumentsnotifier" still uses .desktop files ("kded/recentdocumentsnotifier.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "ksysguard" still uses .desktop files ("kded/ksysguard.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "networkstatus" still uses .desktop files ("kded/networkstatus.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "desktopnotifier" still uses .desktop files ("kded/desktopnotifier.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "remotedirnotify" still uses .desktop files ("kded/remotedirnotify.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "solidautoeject" still uses .desktop files ("kded/solidautoeject.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "kded_baloosearch_kio" still uses .desktop files ("kded/baloosearchfolderupdater.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "ktimezoned" still uses .desktop files ("kded/ktimezoned.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "powerdevil" still uses .desktop files ("kded/powerdevil.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "keyboard" still uses .desktop files ("kded/keyboard.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "freespacenotifier" still uses .desktop files ("kded/freespacenotifier.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "networkwatcher" still uses .desktop files ("kded/networkwatcher.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "touchpad" still uses .desktop files ("kded/touchpad.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "statusnotifierwatcher" still uses .desktop files ("kded/statusnotifierwatcher.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "networkmanagement" still uses .desktop files ("kded/networkmanagement.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "printmanager" still uses .desktop files ("kded/printmanager.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "kmixd" still uses .desktop files ("kded/kmixd.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "kscreen" still uses .desktop files ("kded/kscreen.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "appmenu" still uses .desktop files ("kded/appmenu.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "khotkeys" still uses .desktop files ("kded/khotkeys.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "bluedevil" is already loaded.
kf5.kded: kded module "ksysguard" is already loaded.
kf5.kded: kded module "kded_baloosearch_kio" is already loaded.
kf5.kded: kded module "powerdevil" is already loaded.
kf5.kded: kded module "statusnotifierwatcher" is already loaded.
kf5.kded: kded module "networkmanagement" is already loaded.
kf5.kded: kded module "printmanager" is already loaded.
kf5.kded: kded module "kscreen" is already loaded.
Initializing  "kded_touchpad" :  "kcminit_touchpad"
Initializing  "kcm_access" :  "kcminit_access"
kf5.kservice.sycoca: Trying to open ksycoca from "/home/test/.cache/ksycoca5"
kf5.kinit.klauncher: "/run/current-system/sw/bin/kaccess" (pid 4588) up and running.
Initializing  "kcm_input" :  "kcminit_mouse"
Initializing  "kcm_style" :  "kcminit_style"
QDBusConnection: session D-Bus connection created before QCoreApplication. Application may misbehave.
QDBusConnection: session D-Bus connection created before QCoreApplication. Application may misbehave.
QApplication::qAppName: Please instantiate the QApplication object first
+ test 0 -ne 0
+ /nix/store/01hf35vbx1cv3ykjnlgn3rv6ghaq038q-kservice-5.10.0/bin/kbuildsycoca5
kbuildsycoca5 running...
kf5.kservice.sycoca: Trying to open ksycoca from "/home/test/.cache/ksycoca5"
Reusing existing ksycoca
Recreating ksycoca file ("/home/test/.cache/ksycoca5", version 300)
Still in the time dict (i.e. deleted files) ("apps")
Menu "applications-kmenuedit.menu" not found.
kscreen.kded: Saving current config to file
kscreen.kded: Calculating config ID for KScreen::Config(0x21cead0)
kscreen.kded:   Part of the Id:  "9c1ca28189357f61c79578770202ddcd"
kscreen.kded:   Config ID: "b109d7fa6c569675b32bee52420d1257"
kscreen.kded: Config saved on:  "/home/test/.local/share/kscreen/b109d7fa6c569675b32bee52420d1257"
Saving
Emitting notifyDatabaseChanged ("apps")
+ test -n ''
+ KSMSERVEROPTIONS=
+ test -n ''
+ /nix/store/h92nn8c3nlr86b13y55k7fjksfqprml1-kinit-5.10.0/bin/kwrapper5 ksmserver
kscreen: Primary output changed from KScreen::Output(Id: 448 , Name: "HDMI-0" ) ( "HDMI-0" ) to KScreen::Output(Id: 448 , Name: "HDMI-0" ) ( "HDMI-0" )
kscreen: Primary output changed from KScreen::Output(Id: 448 , Name: "HDMI-0" ) ( "HDMI-0" ) to KScreen::Output(Id: 448 , Name: "HDMI-0" ) ( "HDMI-0" )
kscreen: Requesting missing EDID for outputs (448)
kscreen.kded: Change detected
Configuring Lock Action
XSync seems available and ready
XSync Inited
Supported, init completed
Created alarm 25165825
ksmserver: "/run/user/1002/KSMserver"
ksmserver: KSMServer: SetAProc_loc: conn  0 , prot= local , file= @/tmp/.ICE-unix/4606
ksmserver: KSMServer: SetAProc_loc: conn  1 , prot= unix , file= /tmp/.ICE-unix/4606
ksmserver: KSMServer::restoreSession  "saved at previous logout"
kf5.kinit.klauncher: Service:  0 "/run/current-system/sw/etc/xdg/autostart/baloo_file.desktop"
kf5.kinit.klauncher: "/run/current-system/sw/bin/baloo_file" (pid 4610) up and running.
kf5.kinit.klauncher: Service:  0 "/run/current-system/sw/etc/xdg/autostart/krunner.desktop"
kf5.kservice.sycoca: Trying to open ksycoca from "/home/test/.cache/ksycoca5"
kf5.kinit.klauncher: "/run/current-system/sw/bin/krunner" (pid 4611) up and running.
Session path: "/org/freedesktop/login1/session/_313"
kf5.kinit.klauncher: appId= ":1.16" newAppId= ":1.16" pendingAppId= "org.kde.krunner"
kf5.kinit.klauncher: appId= "org.kde.baloo" newAppId= "org.kde.baloo" pendingAppId= "org.kde.krunner"
kf5.kinit.klauncher: appId= ":1.17" newAppId= ":1.17" pendingAppId= "org.kde.krunner"
kf5.kinit.klauncher: Service:  0 "/run/current-system/sw/etc/xdg/autostart/plasmashell.desktop"
kf5.kinit.klauncher: "/run/current-system/sw/bin/plasmashell" (pid 4615) up and running.
kf5.kinit.klauncher: appId= ":1.18" newAppId= ":1.18" pendingAppId= "org.kde.plasmashell"
"/home/test/.local/share/baloo/file/" true
completeShutdownOrCheckpoint called
kwin_core: Extensions: shape: 0x "11"  composite: 0x "4"  render: 0x "b"  fixes: 0x "50"  randr: 0x "14"  sync: 0x "31"  damage: 0x  "11" 

kscreen.kded: Saving current config to file
kscreen.kded: Calculating config ID for KScreen::Config(0x21cead0)
kscreen.kded:   Part of the Id:  "9c1ca28189357f61c79578770202ddcd"
kscreen.kded:   Config ID: "b109d7fa6c569675b32bee52420d1257"
kscreen.kded: Config saved on:  "/home/test/.local/share/kscreen/b109d7fa6c569675b32bee52420d1257"
kf5.kinit.klauncher: appId= ":1.19" newAppId= ":1.19" pendingAppId= "org.kde.plasmashell"
kf5.kinit.klauncher: Service:  0 "/run/current-system/sw/etc/xdg/autostart/polkit-kde-authentication-agent-1.desktop"
kf5.kinit.klauncher: "/nix/store/6bljxdvc55251pmx77ga668j4is949f4-polkit-kde-agent-1-5.3.2/lib/libexec/polkit-kde-authentication-agent-1" (pid 4618) up and running.
kf5.kinit.klauncher: appId= ":1.20" newAppId= ":1.20" pendingAppId= "*.polkit-kde-authentication-agent-1"
kf5.kinit.klauncher: appName= "20"
New PolkitAgentListener  0x2403500
Adding new listener  PolkitQt1::Agent::Listener(0x2491830) for  0x2403500
Listener online
true
Invalid service name "/org/kde/polkit-kde-authentication-agent-1" using: "/org/kde/polkitkdeauthenticationagent1"
kf5.kinit.klauncher: Service:  0 ""
ksmserver: Autostart 0 done
kcminit not running? If we are running with mobile profile or in another platform other than X11 this is normal.
ksmserver: Kcminit phase 1 done
kf5.kinit.klauncher: Service:  1 "/run/current-system/sw/etc/xdg/autostart/kwrited-autostart.desktop"
kf5.kinit.klauncher: "/run/current-system/sw/bin/kwrited" (pid 4622) up and running.
kf5.kinit.klauncher: Service:  1 "/run/current-system/sw/etc/xdg/autostart/restore_kmix_volumes.desktop"
kf5.kinit.klauncher: "/run/current-system/sw/bin/kmixctrl" (pid 4623) up and running.
kf5.kinit.klauncher: Service:  1 ""
ksmserver: Autostart 1 done
kf5.kded: Loading second phase autoload
kf5.kinit.klauncher: Service:  2 "/run/current-system/sw/etc/xdg/autostart/kmix_autostart.desktop"
kf5.kservice.sycoca: Trying to open ksycoca from "/home/test/.cache/ksycoca5"
kf5.kded: kded module "remotedirnotify" still uses .desktop files ("kded/remotedirnotify.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "recentdocumentsnotifier" still uses .desktop files ("kded/recentdocumentsnotifier.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "kscreen" still uses .desktop files ("kded/kscreen.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "appmenu" still uses .desktop files ("kded/appmenu.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "khotkeys" still uses .desktop files ("kded/khotkeys.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "statusnotifierwatcher" still uses .desktop files ("kded/statusnotifierwatcher.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "ktimezoned" still uses .desktop files ("kded/ktimezoned.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "powerdevil" still uses .desktop files ("kded/powerdevil.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "desktopnotifier" still uses .desktop files ("kded/desktopnotifier.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "platformstatus" still uses .desktop files ("kded/platformstatus.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "solidautoeject" still uses .desktop files ("kded/solidautoeject.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "freespacenotifier" still uses .desktop files ("kded/freespacenotifier.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "keyboard" still uses .desktop files ("kded/keyboard.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "kded_baloosearch_kio" still uses .desktop files ("kded/baloosearchfolderupdater.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "proxyscout" has already been found using JSON metadata, please don't install the now unneeded .desktop file ("kded/proxyscout.desktop").
kf5.kded: kded module "printmanager" still uses .desktop files ("kded/printmanager.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "soliduiserver" still uses .desktop files ("kded/soliduiserver.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "networkstatus" still uses .desktop files ("kded/networkstatus.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "kmixd" still uses .desktop files ("kded/kmixd.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "touchpad" still uses .desktop files ("kded/touchpad.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "networkmanagement" still uses .desktop files ("kded/networkmanagement.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "ksysguard" still uses .desktop files ("kded/ksysguard.desktop"). Please port it to JSON metadata.
kf5.kded: kded module "networkwatcher" still uses .desktop files ("kded/networkwatcher.desktop"). Please port it to JSON metadata.
kf5.kded: 2nd phase: loading "remotedirnotify"
kf5.kded: found kded module "remotedirnotify" by prepending 'kded_' to the library path, please fix your metadata.
kf5.kded: Successfully loaded module "remotedirnotify"
kf5.kded: 2nd phase: loading "appmenu"
kf5.kinit.klauncher: "/run/current-system/sw/bin/kmix" (pid 4624) up and running.
"/home/test"
"/home/test"
kf5.kded: found kded module "appmenu" by prepending 'kded_' to the library path, please fix your metadata.
kf5.kinit.klauncher: appId= "org.kde.kappmenu" newAppId= "org.kde.kappmenu" pendingAppId= "*.kmix"
kf5.kinit.klauncher: appName= "kappmenu"
kf5.kded: Successfully loaded module "appmenu"
kf5.kded: 2nd phase: loading "khotkeys"
kf5.kded: found kded module "khotkeys" by prepending 'kded_' to the library path, please fix your metadata.
Installing the delayed initialization callback.
kf5.kded: Successfully loaded module "khotkeys"
kf5.kded: 2nd phase: loading "ktimezoned"
kf5.kded: found kded module "ktimezoned" by prepending 'kded_' to the library path, please fix your metadata.
System timezone has been changed, new timezone is "Israel"
Successfully opened connection to inotify: 19
kf5.kinit.klauncher: appId= ":1.21" newAppId= ":1.21" pendingAppId= "*.kmix"
kf5.kinit.klauncher: appName= "21"
kf5.kinit.klauncher: appId= ":1.22" newAppId= ":1.22" pendingAppId= "*.kmix"
kf5.kinit.klauncher: appName= "22"
QDBusConnection: session D-Bus connection created before QCoreApplication. Application may misbehave.
kf5.kinit.klauncher: Service:  2 ""
QDBusConnection: session D-Bus connection created before QCoreApplication. Application may misbehave.
kf5.kded: Successfully loaded module "ktimezoned"
kf5.kded: 2nd phase: loading "platformstatus"
kf5.kded: Successfully loaded module "platformstatus"
kf5.kded: 2nd phase: loading "solidautoeject"
kf5.kded: found kded module "solidautoeject" by prepending 'kded_' to the library path, please fix your metadata.
kf5.kded: Successfully loaded module "solidautoeject"
kf5.kded: 2nd phase: loading "freespacenotifier"
kf5.kded: found kded module "freespacenotifier" by prepending 'kded_' to the library path, please fix your metadata.
kf5.kded: Successfully loaded module "freespacenotifier"
kf5.kded: 2nd phase: loading "keyboard"
kf5.kded: found kded module "keyboard" by prepending 'kded_' to the library path, please fix your metadata.
kcm_keyboard: Fetched layout groups from X server:  layouts: ("us")     variants: ("")
kcm_keyboard: Parsing xkb rules from "/nix/store/jkjgfpqdgy2pzwy3plaxswjkh424n9l2-xkeyboard-config-2.15/share/X11/xkb/rules/evdev.xml"
kcm_keyboard: xkbConfigRegistry version "1.1"
"Trying to convert empty KLocalizedString to QString."
"Trying to convert empty KLocalizedString to QString."
"Trying to convert empty KLocalizedString to QString."
kcm_keyboard: Parsing xkb rules from "/nix/store/jkjgfpqdgy2pzwy3plaxswjkh424n9l2-xkeyboard-config-2.15/share/X11/xkb/rules/evdev.extras.xml"
kcm_keyboard: Merged from extra rules: 37 layouts, 0 models, 0 option groups
kcm_keyboard: Configuring keyboard
kcm_keyboard: configuring layouts false configuring options false
kcm_keyboard: Fetched layout groups from X server:  layouts: ("us")     variants: ("")
kcm_keyboard: Cleaning component shortcuts on load false
kcm_keyboard: Registered for new device events from XInput, class 81
kcm_keyboard: qCoreApp QApplication(0x7ffdaf9b70e0)
kcm_keyboard: loginMode: ""
Failed to open layout memory xml file for reading "/home/test/.local/share/kded5/keyboard/session/layout_memory.xml" error: 5
kf5.kded: Successfully loaded module "keyboard"
kf5.kded: 2nd phase: loading "networkstatus"
kf5.kded: Successfully loaded module "networkstatus"
kf5.kded: 2nd phase: loading "kmixd"
kf5.kded: found kded module "kmixd" by prepending 'kded_' to the library path, please fix your metadata.
kmix: kmixd: Triggering delayed initialization
kf5.kded: Successfully loaded module "kmixd"
kf5.kded: 2nd phase: loading "touchpad"
kf5.kded: found kded module "touchpad" by prepending 'kded_' to the library path, please fix your metadata.
kf5.kded: Successfully loaded module "touchpad"
Delayed initialization.
ksmserver: Kcminit phase 2 done
ksmserver: Autostart 2 done
true
Reloading the khotkeys configuration
No version specified in file:
Failed to load defaults from "/nix/store/cdqjahll8wp50fjk57i0rzclysm62gja-kdelibs4support-5.10.0/share/khotkeys/defaults.khotkeys"
true
false
Enabled: false
Handler: 0
Exclude: 0x0  Match?  false
false
Gesture ungrab
Version 2 File!
Imported file "/nix/store/l92p837qci3b15bnz2ank15wz8b5iagc-system-path/share/khotkeys/konqueror_gestures_kde321.khotkeys"
Version 2 File!
SHO QKeySequence("Print")
SHO QObject(0x0) 
Imported file "/nix/store/l92p837qci3b15bnz2ank15wz8b5iagc-system-path/share/khotkeys/printscreen.khotkeys"
Version 2 File!
SHO QKeySequence("Search")
SHO QObject(0x0) 
Imported file "/nix/store/l92p837qci3b15bnz2ank15wz8b5iagc-system-path/share/khotkeys/defaults.khotkeys"
Version 2 File!
SHO QKeySequence("Ctrl+Alt+I")
SHO QObject(0x0) 
SHO QKeySequence("Ctrl+Alt+H")
SHO QObject(0x0) 
SHO QKeySequence("Ctrl+Alt+T")
SHO QObject(0x0) 
SHO QKeySequence("Ctrl+W")
SHO QObject(0x0) 
SHO QKeySequence("Ctrl+Alt+W")
SHO QObject(0x0) 
SHO QKeySequence("Ctrl+Alt+B")
SHO QObject(0x0) 
SHO QKeySequence("Meta+E")
SHO QObject(0x0) 
Imported file "/nix/store/l92p837qci3b15bnz2ank15wz8b5iagc-system-path/share/khotkeys/kde32b1.khotkeys"
QString::arg: Argument missing: "hw%i" , 0
QString::arg: Argument missing: "hw%i" , 1
XSync seems available and ready
XSync Inited
Supported, init completed
Normal
KXMLGUI file found at deprecated location ("/run/current-system/sw/share/kmix/kmixui.rc") -- please use ${KXMLGUI_INSTALL_DIR} to install this file instead.
Shortcut for action  "hide_kmixwindow" "Hide Mixer Window" set with QAction::setShortcut()! Use KActionCollection::setDefaultShortcut(s) instead.
Shortcut for action  "save_1" "Save volume profile 1" set with QAction::setShortcut()! Use KActionCollection::setDefaultShortcut(s) instead.
Shortcut for action  "save_2" "Save volume profile 2" set with QAction::setShortcut()! Use KActionCollection::setDefaultShortcut(s) instead.
Shortcut for action  "save_3" "Save volume profile 3" set with QAction::setShortcut()! Use KActionCollection::setDefaultShortcut(s) instead.
Shortcut for action  "save_4" "Save volume profile 4" set with QAction::setShortcut()! Use KActionCollection::setDefaultShortcut(s) instead.
Shortcut for action  "load_1" "Load volume profile 1" set with QAction::setShortcut()! Use KActionCollection::setDefaultShortcut(s) instead.
Shortcut for action  "load_2" "Load volume profile 2" set with QAction::setShortcut()! Use KActionCollection::setDefaultShortcut(s) instead.
Shortcut for action  "load_3" "Load volume profile 3" set with QAction::setShortcut()! Use KActionCollection::setDefaultShortcut(s) instead.
Shortcut for action  "load_4" "Load volume profile 4" set with QAction::setShortcut()! Use KActionCollection::setDefaultShortcut(s) instead.
Your code needs to be ported in KF5.  See the Ki18n programmers guide.
"/home/test/.xsession-errors"
Created alarm 31457281
Normal
Constructing a KPluginInfo object from old style JSON. Please use kcoreaddons_desktop_to_json() for "/nix/store/i43s8y41m0aw8xx5jhgl2bbglghqsds0-oxygen-5.3.2/lib/qt5/plugins/org.kde.kdecoration2/oxygendecoration.so" instead of kservice_desktop_to_json() in your CMake code.
Constructing a KPluginInfo object from old style JSON. Please use kcoreaddons_desktop_to_json() for "/nix/store/7k28cc0f7k4mbbps50ybyhz485lp8vhs-breeze-qt5-5.3.2/lib/qt5/plugins/org.kde.kdecoration2/breezedecoration.so" instead of kservice_desktop_to_json() in your CMake code.
Constructing a KPluginInfo object from old style JSON. Please use kcoreaddons_desktop_to_json() for "/nix/store/jvydjzb2lyzlz4xl9f10icqcx236qp9p-kwin-5.3.2/lib/qt5/plugins/org.kde.kdecoration2/kwin5_aurorae.so" instead of kservice_desktop_to_json() in your CMake code.
kf5.kservice.sycoca: Trying to open ksycoca from "/home/test/.cache/ksycoca5"
Trying to load decoration plugin:  "/nix/store/7k28cc0f7k4mbbps50ybyhz485lp8vhs-breeze-qt5-5.3.2/lib/qt5/plugins/org.kde.kdecoration2/breezedecoration.so"
QString::arg: Argument missing: "hw%i" , 0
QString::arg: Argument missing: "hw%i" , 1
kwin_core: screens:  1 desktops:  1
kwin_core: Done.
service is "org.kde.StatusNotifierItem-4626-1"
kwin_core: screens:  1 desktops:  1
kwin_core: Done.
Registering a client interface to the KStatusNotifierWatcher
Registering "org.kde.StatusNotifierItem-4626-1/StatusNotifierItem" to system tray
QXcbConnection: XCB error: 3 (BadWindow), sequence: 671, resource id: 41943045, major code: 12 (ConfigureWindow), minor code: 0
QXcbConnection: XCB error: 3 (BadWindow), sequence: 676, resource id: 41943045, major code: 3 (GetWindowAttributes), minor code: 0
QXcbConnection: XCB error: 9 (BadDrawable), sequence: 677, resource id: 41943045, major code: 14 (GetGeometry), minor code: 0
QXcbConnection: XCB error: 3 (BadWindow), sequence: 679, resource id: 41943045, major code: 8 (MapWindow), minor code: 0
QXcbConnection: XCB error: 3 (BadWindow), sequence: 680, resource id: 41943045, major code: 12 (ConfigureWindow), minor code: 0
kwin_core: Initializing OpenGL compositing
Trying to use rootObject before initialization is completed, whilst using setInitializationDelayed. Forcing completion
kwin_core: Choosing GLXFBConfig 0xb5 X visual 0x2b depth 24 RGBA 8:8:8:0 ZS 0:0
OpenGL vendor string:                   NVIDIA Corporation
OpenGL renderer string:                 GeForce GTX 750 Ti/PCIe/SSE2
OpenGL version string:                  4.5.0 NVIDIA 352.30
OpenGL shading language version string: 4.50 NVIDIA
Driver:                                 NVIDIA
Driver version:                         352.30
GPU class:                              Unknown
OpenGL version:                         4.5
GLSL version:                           4.50
X server version:                       1.17.2
Linux kernel version:                   4.1.6
Requires strict binding:                no
GLSL shaders:                           yes
Texture NPOT support:                   yes
Virtual Machine:                        no
Direct rendering: true 

kwin_core: Initializing fences for synchronization with the X command stream
kwin_core: Color correction: false
"/home/test/.nv"
Updating :  "/home/test/.nv"
"/home/test/.nv"
Normal
Basic queue not empty, so no file queue.
Normal
kwin_core: 0x20071: Buffer detailed info: Buffer object 1 (bound to GL_ARRAY_BUFFER_ARB, usage hint is GL_DYNAMIC_DRAW) will use SYSTEM HEAP memory as the source for buffer object operations.
kwin_core: 0x20071: Buffer detailed info: Buffer object 1 (bound to GL_ARRAY_BUFFER_ARB, usage hint is GL_DYNAMIC_DRAW) has been mapped WRITE_ONLY in SYSTEM HEAP memory (fast).
kwin_core: OpenGL 2 compositing successfully initialized
kwin_core: Vertical Refresh rate  60 Hz ( "primary screen" )
kf5.kservice.sycoca: Trying to open ksycoca from "/home/test/.cache/ksycoca5"
QXcbConnection: XCB error: 3 (BadWindow), sequence: 771, resource id: 44040194, major code: 18 (ChangeProperty), minor code: 0
QXcbConnection: XCB error: 3 (BadWindow), sequence: 775, resource id: 44040196, major code: 18 (ChangeProperty), minor code: 0
QXcbConnection: XCB error: 3 (BadWindow), sequence: 779, resource id: 44040197, major code: 18 (ChangeProperty), minor code: 0
kwin_core: screens:  1 desktops:  1
kwin_core: Done.
QXcbConnection: XCB error: 3 (BadWindow), sequence: 783, resource id: 44040198, major code: 18 (ChangeProperty), minor code: 0
kwin_core: Successfully loaded built-in effect:  "blur"
kwin_core: Session path: "/org/freedesktop/login1/session/_313"
kwin_core: Successfully loaded built-in effect:  "contrast"
kwin_core: Successfully loaded built-in effect:  "dashboard"
kwin_core: Successfully loaded scripted effect:  "kwin4_effect_dialogparent"
kwin_core: Successfully loaded built-in effect:  "desktopgrid"
kwin_core: Successfully loaded scripted effect:  "kwin4_effect_windowaperture"
kwin_core: Successfully loaded built-in effect:  "highlightwindow"
kwin_core: Successfully loaded scripted effect:  "kwin4_effect_translucency"
kwin_core: Successfully loaded built-in effect:  "kscreen"
kwin_core: Successfully loaded scripted effect:  "kwin4_effect_maximize"
kwineffects: Incorrect Property state, immediate stop:  7471104
kwin_core: Successfully loaded built-in effect:  "logout"
kwin_core: Successfully loaded scripted effect:  "kwin4_effect_fade"
kwin_core: Successfully loaded built-in effect:  "minimizeanimation"
kwin_core: Successfully loaded scripted effect:  "kwin4_effect_login"
kwin_core: Successfully loaded built-in effect:  "presentwindows"
kwin_core: Successfully loaded built-in effect:  "screenedge"
kwin_core: Successfully loaded built-in effect:  "screenshot"
kwin_core: Successfully loaded built-in effect:  "slide"
kwin_core: Successfully loaded built-in effect:  "slidingpopups"
kwin_core: Successfully loaded built-in effect:  "startupfeedback"
kwin_core: Successfully loaded built-in effect:  "zoom"
kwin_core: User timestamp, ASN: 3387220
kwin_core: User timestamp, final: 'ID: 35651600 ;WMCLASS: "plasmashell" : "plasmashell" ;Caption: "Desktop — Plasma" ' : 3387220
kwin_core: Activation: No client active, allowing
kwin_core: screens:  1 desktops:  1
kwin_core: Done.
Enabled: false
Handler: 0
Exclude: 0x0  Match?  false
false
Gesture ungrab
KCrash: Attempting to start /nix/store/xqkckrr3lgkcjwr56wfg6dcq483a1ja7-plasma-workspace-5.3.2/bin/krunner from kdeinit
KCrash: Application 'krunner' crashing...
KCrash: Attempting to start /run/current-system/sw/lib/libexec/drkonqi from kdeinit
Using FBConfig 0x108 for visual 0x84
kwin_core: 0x20071: Buffer detailed info: Buffer object 2 (bound to GL_ELEMENT_ARRAY_BUFFER_ARB, usage hint is GL_STATIC_DRAW) will use VIDEO memory as the source for buffer object operations.
Using /proc to determine executable path
Executable is: "/nix/store/xqkckrr3lgkcjwr56wfg6dcq483a1ja7-plasma-workspace-5.3.2/bin/krunner"
Executable exists: true
Enabling drkonqi crash catching
Invalid pixmap specified.
No frame loaded
No frame loaded
No frame loaded
No frame loaded
No frame loaded
No frame loaded
kwin_core: User timestamp, ASN: 4294967295
kwin_core: User timestamp, final: 'ID: 46137349 ;WMCLASS: "drkonqi" : "drkonqi" ;Caption: "krunner" ' : 3388577
kwin_core: Activation: No client active, allowing
kwin_core: screens:  1 desktops:  1
kwin_core: Done.
Enabled: false
Handler: 0
Exclude: 0x0  Match?  false
false
Gesture ungrab
Trying to use rootObject before initialization is completed, whilst using setInitializationDelayed. Forcing completion
Using FBConfig 0xb9 for visual 0x2d
kmix: kmixd: Delayed initialization running now
QString::arg: Argument missing: "hw%i" , 0
QString::arg: Argument missing: "hw%i" , 1
kmix: kmixd: Delayed initialization done
Application::crashHandler() called with signal 11; recent crashes: 1
kwin_core: screens:  1 desktops:  1
kwin_core: Done.
Enabled: false
Handler: 0
Exclude: 0x0  Match?  false
false
Gesture ungrab
QXcbConnection: XCB error: 3 (BadWindow), sequence: 1576, resource id: 46137349, major code: 19 (DeleteProperty), minor code: 0
QXcbConnection: XCB error: 3 (BadWindow), sequence: 1589, resource id: 46137349, major code: 19 (DeleteProperty), minor code: 0
QXcbConnection: XCB error: 3 (BadWindow), sequence: 1590, resource id: 46137349, major code: 18 (ChangeProperty), minor code: 0
QXcbConnection: XCB error: 3 (BadWindow), sequence: 1591, resource id: 46137349, major code: 19 (DeleteProperty), minor code: 0
QXcbConnection: XCB error: 3 (BadWindow), sequence: 1592, resource id: 46137349, major code: 19 (DeleteProperty), minor code: 0
QXcbConnection: XCB error: 3 (BadWindow), sequence: 1593, resource id: 46137349, major code: 19 (DeleteProperty), minor code: 0
QXcbConnection: XCB error: 3 (BadWindow), sequence: 1594, resource id: 46137349, major code: 7 (ReparentWindow), minor code: 0
QXcbConnection: XCB error: 3 (BadWindow), sequence: 1595, resource id: 46137349, major code: 6 (ChangeSaveSet), minor code: 0
QXcbConnection: XCB error: 3 (BadWindow), sequence: 1596, resource id: 46137349, major code: 2 (ChangeWindowAttributes), minor code: 0
QXcbConnection: XCB error: 3 (BadWindow), sequence: 1597, resource id: 46137349, major code: 10 (UnmapWindow), minor code: 0
Enabled: false
Handler: 0
Exclude: 0x0  Match?  false
false
Gesture ungrab
QXcbConnection: XCB error: 3 (BadWindow), sequence: 1614, resource id: 46137358, major code: 18 (ChangeProperty), minor code: 0
KCrash: Application 'plasmashell' crashing...
KCrash: Attempting to start /run/current-system/sw/lib/libexec/drkonqi from kdeinit
Using /proc to determine executable path
Executable is: "/nix/store/xqkckrr3lgkcjwr56wfg6dcq483a1ja7-plasma-workspace-5.3.2/bin/plasmashell"
Executable exists: true
Enabling drkonqi crash catching
Invalid pixmap specified.
No frame loaded
No frame loaded
No frame loaded
No frame loaded
No frame loaded
No frame loaded
kwin_core: User timestamp, ASN: 4294967295
kwin_core: User timestamp, final: 'ID: 44040197 ;WMCLASS: "drkonqi" : "drkonqi" ;Caption: "Plasma" ' : 3391175
kwin_core: Activation: No client active, allowing
kwin_core: screens:  1 desktops:  1
kwin_core: Done.
Enabled: false
Handler: 0
Exclude: 0x0  Match?  false
false
Gesture ungrab
QXcbConnection: XCB error: 3 (BadWindow), sequence: 2058, resource id: 46137350, major code: 18 (ChangeProperty), minor code: 0
kwin_core: User timestamp, ASN: 3391324
kwin_core: User timestamp, final: 'ID: 29360144 ;WMCLASS: "plasmashell" : "plasmashell" ;Caption: "Desktop — Plasma" ' : 3391324
kwin_core: Activation, compared: 'ID: 29360144 ;WMCLASS: "plasmashell" : "plasmashell" ;Caption: "Desktop — Plasma" ' : 3391324 : 3391175 : true 

kwin_core: screens:  1 desktops:  1
kwin_core: Done.
kwin_core: screens:  1 desktops:  1
kwin_core: Done.
Enabled: false
Handler: 0
Exclude: 0x0  Match?  false
false
Gesture ungrab
QXcbConnection: XCB error: 3 (BadWindow), sequence: 2315, resource id: 44040197, major code: 19 (DeleteProperty), minor code: 0
QXcbConnection: XCB error: 3 (BadWindow), sequence: 2328, resource id: 44040197, major code: 19 (DeleteProperty), minor code: 0
QXcbConnection: XCB error: 3 (BadWindow), sequence: 2329, resource id: 44040197, major code: 18 (ChangeProperty), minor code: 0
QXcbConnection: XCB error: 3 (BadWindow), sequence: 2330, resource id: 44040197, major code: 19 (DeleteProperty), minor code: 0
QXcbConnection: XCB error: 3 (BadWindow), sequence: 2331, resource id: 44040197, major code: 19 (DeleteProperty), minor code: 0
QXcbConnection: XCB error: 3 (BadWindow), sequence: 2332, resource id: 44040197, major code: 19 (DeleteProperty), minor code: 0
QXcbConnection: XCB error: 3 (BadWindow), sequence: 2333, resource id: 44040197, major code: 7 (ReparentWindow), minor code: 0
QXcbConnection: XCB error: 3 (BadWindow), sequence: 2334, resource id: 44040197, major code: 6 (ChangeSaveSet), minor code: 0
QXcbConnection: XCB error: 3 (BadWindow), sequence: 2335, resource id: 44040197, major code: 2 (ChangeWindowAttributes), minor code: 0
QXcbConnection: XCB error: 3 (BadWindow), sequence: 2336, resource id: 44040197, major code: 10 (UnmapWindow), minor code: 0
Enabled: false
Handler: 0
Exclude: 0x0  Match?  false
false
Gesture ungrab
QXcbConnection: XCB error: 3 (BadWindow), sequence: 2355, resource id: 44040206, major code: 18 (ChangeProperty), minor code: 0
kwin_core: screens:  1 desktops:  1
kwin_core: Done.
QXcbConnection: XCB error: 3 (BadWindow), sequence: 2414, resource id: 35651600, major code: 15 (QueryTree), minor code: 0
Application::crashHandler() called with signal 11; recent crashes: 2
KCrash: Application 'plasmashell' crashing...
KCrash: Attempting to start /run/current-system/sw/lib/libexec/drkonqi from kdeinit
Using /proc to determine executable path
Executable is: "/nix/store/xqkckrr3lgkcjwr56wfg6dcq483a1ja7-plasma-workspace-5.3.2/bin/plasmashell"
Executable exists: true
Enabling drkonqi crash catching
Invalid pixmap specified.
No frame loaded
No frame loaded
No frame loaded
No frame loaded
No frame loaded
No frame loaded
kwin_core: User timestamp, ASN: 4294967295
kwin_core: User timestamp, final: 'ID: 44040197 ;WMCLASS: "drkonqi" : "drkonqi" ;Caption: "Plasma" ' : 3393626
kwin_core: Activation: No client active, allowing
kwin_core: screens:  1 desktops:  1
kwin_core: Done.
Enabled: false
Handler: 0
Exclude: 0x0  Match?  false
false
Gesture ungrab
QXcbConnection: XCB error: 3 (BadWindow), sequence: 2852, resource id: 46137349, major code: 18 (ChangeProperty), minor code: 0
QXcbConnection: XCB error: 3 (BadWindow), sequence: 2856, resource id: 46137350, major code: 18 (ChangeProperty), minor code: 0
kwin_core: User timestamp, ASN: 3393778
kwin_core: User timestamp, final: 'ID: 35651600 ;WMCLASS: "plasmashell" : "plasmashell" ;Caption: "Desktop — Plasma" ' : 3393778
kwin_core: Activation, compared: 'ID: 35651600 ;WMCLASS: "plasmashell" : "plasmashell" ;Caption: "Desktop — Plasma" ' : 3393778 : 3393626 : true 

kwin_core: screens:  1 desktops:  1
kwin_core: Done.
Application::crashHandler() called with signal 11; recent crashes: 3
Too many crashes in short order or respawning disabled, not restarting automatically.
KCrash: Application 'plasmashell' crashing...
KCrash: Attempting to start /run/current-system/sw/lib/libexec/drkonqi from kdeinit
Using /proc to determine executable path
Executable is: "/nix/store/xqkckrr3lgkcjwr56wfg6dcq483a1ja7-plasma-workspace-5.3.2/bin/plasmashell"
Executable exists: true
Enabling drkonqi crash catching
Invalid pixmap specified.
No frame loaded
No frame loaded
No frame loaded
No frame loaded
No frame loaded
No frame loaded
kwin_core: User timestamp, ASN: 4294967295
kwin_core: User timestamp, final: 'ID: 46137349 ;WMCLASS: "drkonqi" : "drkonqi" ;Caption: "Plasma <2>‎" ' : 3395067
kwin_core: Activation, compared: 'ID: 46137349 ;WMCLASS: "drkonqi" : "drkonqi" ;Caption: "Plasma <2>‎" ' : 3395067 : 3393626 : true 

kwin_core: screens:  1 desktops:  1
kwin_core: Done.
Enabled: false
Handler: 0
Exclude: 0x0  Match?  false
false
Gesture ungrab
Sending SIGSTOP to process
kwin_core: screens:  1 desktops:  1
kwin_core: Done.
QXcbConnection: XCB error: 3 (BadWindow), sequence: 3446, resource id: 29360144, major code: 15 (QueryTree), minor code: 0
kwin_core: screens:  1 desktops:  1
kwin_core: Done.
Enabled: false
Handler: 0
Exclude: 0x0  Match?  false
false
Gesture ungrab
Enabled: false
QXcbConnection: XCB error: 3 (BadWindow), sequence: 3593, resource id: 46137358, major code: 18 (ChangeProperty), minor code: 0
Handler: 0
Exclude: 0x0  Match?  false
false
Gesture ungrab
kwin_core: screens:  1 desktops:  1
kwin_core: Done.
QXcbConnection: XCB error: 3 (BadWindow), sequence: 3717, resource id: 35651600, major code: 15 (QueryTree), minor code: 0
Sending SIGCONT to process
kwin_core: screens:  1 desktops:  1
kwin_core: Done.
Enabled: false
Handler: 0
Exclude: 0x0  Match?  false
false
Gesture ungrab
QXcbConnection: XCB error: 3 (BadWindow), sequence: 3783, resource id: 44040197, major code: 15 (QueryTree), minor code: 0
QXcbConnection: XCB error: 3 (BadWindow), sequence: 3805, resource id: 44040206, major code: 18 (ChangeProperty), minor code: 0
kwin_core: 0x20071: Buffer detailed info: Buffer object 3 (bound to GL_ARRAY_BUFFER_ARB, usage hint is GL_STATIC_DRAW) will use VIDEO memory as the source for buffer object operations.
powerdevil: ACTIVE SESSION PATH CHANGED: "/org/freedesktop/login1/session/_311"
powerdevil: Current session is now inactive
powerdevil: ACTIVE SESSION PATH CHANGED: "/"
powerdevil: Switched to inactive session - leaving unchanged
"/home/test/.bash_history"
Normal
powerdevil: ACTIVE SESSION PATH CHANGED: "/org/freedesktop/login1/session/_313"
powerdevil: Current session is now active
kwin_core: 0x20071: Buffer detailed info: Buffer object 1 (bound to GL_VERTEX_ATTRIB_ARRAY_BUFFER_BINDING_ARB (0), and GL_ARRAY_BUFFER_ARB, usage hint is GL_DYNAMIC_DRAW) stored in HOST MEMORY has been updated.
kwin_core: 0x20092: Program/shader state performance warning: Fragment Shader is going to be recompiled because the shader key based on GL state mismatches.
kwin_core: 0x20071: Buffer detailed info: Buffer object 1 (bound to GL_VERTEX_ATTRIB_ARRAY_BUFFER_BINDING_ARB (0), and GL_ARRAY_BUFFER_ARB, usage hint is GL_DYNAMIC_DRAW) stored in SYSTEM HEAP memory has been updated.
kwin_core: 0x20071: Buffer detailed info: Buffer object 1 (bound to GL_VERTEX_ATTRIB_ARRAY_BUFFER_BINDING_ARB (0), and GL_ARRAY_BUFFER_ARB, usage hint is GL_DYNAMIC_DRAW) will use SYSTEM HEAP memory as the source for buffer object operations.
kwin_core: 0x20071: Buffer detailed info: Buffer object 1 (bound to GL_VERTEX_ATTRIB_ARRAY_BUFFER_BINDING_ARB (0), and GL_ARRAY_BUFFER_ARB, usage hint is GL_DYNAMIC_DRAW) will use SYSTEM HEAP memory as the source for buffer object operations.
kcm_keyboard: configuring layouts false configuring options false
kcm_keyboard: Fetched layout groups from X server:  layouts: ("us")     variants: ("")
The X11 connection broke (error 1). Did the X11 server die?
kdeinit5: Fatal IO error: client killed
The X11 connection broke (error 1). Did the X11 server die?
kdeinit5: sending SIGHUP to children.
klauncher: Exiting on signal 1
The X11 connection broke (error 1). Did the X11 server die?
kdeinit5: sending SIGTERM to children.
kdeinit5: Exit.
Unexpected response from KInit (response = 0).
+ test 255 -eq 255
+ echo 'startkde: Could not start ksmserver. Check your installation.'
startkde: Could not start ksmserver. Check your installation.
+ test -n 4529
+ kill 4529
+ /nix/store/1rjcbnlppg2z7dx35xazl8s83x3ibm7s-xmessage-1.0.4/bin/xmessage -geometry 500x100 'Could not start ksmserver. Check your installation.'
QProcess: Destroyed while process ("kwin_x11") is still running.
The X11 connection broke: I/O error (code 1)
XIO:  fatal IO error 6 (No such device or address) on X server ":0"
      after 186 requests (186 known processed) with 0 events remaining.
The X11 connection broke (error 1). Did the X11 server die?
Error: Can't open display: :0
++ /nix/store/ja2j2fsi65ql8k51i4ddg9risvzb01cn-kconfig-5.10.0/bin/kreadconfig5 --file startkderc --group WaitForDrKonqi --key Enabled --default true
+ wait_drkonqi=true
+ test xtruex = xtruex
++ /nix/store/ja2j2fsi65ql8k51i4ddg9risvzb01cn-kconfig-5.10.0/bin/kreadconfig5 --file startkderc --group WaitForDrKonqi --key Timeout --default 900
+ wait_drkonqi_timeout=900
+ wait_drkonqi_counter=0
+ /nix/store/491av6gnrw6rv9syl6kzv74gw7pzh80d-qttools-5.4.2/bin/qdbus
+ /nix/store/qrk6cndaf867z1blcfa9hpxrlar265j7-gnugrep-2.21/bin/grep '^[^w]*org.kde.drkonqi'
Could not connect to D-Bus server: org.freedesktop.DBus.Error.NoServer: Failed to connect to socket /tmp/dbus-eexiA90RQr: Connection refused
+ echo 'startkde: Shutting down...'
startkde: Shutting down...
+ test -n 4529
+ kill 4529
+ /nix/store/h92nn8c3nlr86b13y55k7fjksfqprml1-kinit-5.10.0/bin/kdeinit5_shutdown
kdeinit5_wrapper: Warning: connect(/run/user/1002/kdeinit5__0) failed: : No such file or directory
Error: Can not contact kdeinit5!
+ echo 'startkde: Running shutdown scripts...'
startkde: Running shutdown scripts...
++ echo '/home/test/.config/plasma-workspace
/home/test/.nix-profile/etc/xdg/plasma-workspace
/nix/var/nix/profiles/default/etc/xdg/plasma-workspace
/run/current-system/sw/etc/xdg/plasma-workspace'
+ for prefix in '`echo "$scriptpath"`'
++ ls /home/test/.config/plasma-workspace/shutdown
++ /nix/store/qrk6cndaf867z1blcfa9hpxrlar265j7-gnugrep-2.21/bin/egrep -v '(~|\.bak)$'
+ for prefix in '`echo "$scriptpath"`'
++ ls /home/test/.nix-profile/etc/xdg/plasma-workspace/shutdown
++ /nix/store/qrk6cndaf867z1blcfa9hpxrlar265j7-gnugrep-2.21/bin/egrep -v '(~|\.bak)$'
+ for prefix in '`echo "$scriptpath"`'
++ ls /nix/var/nix/profiles/default/etc/xdg/plasma-workspace/shutdown
++ /nix/store/qrk6cndaf867z1blcfa9hpxrlar265j7-gnugrep-2.21/bin/egrep -v '(~|\.bak)$'
+ for prefix in '`echo "$scriptpath"`'
++ ls /run/current-system/sw/etc/xdg/plasma-workspace/shutdown
++ /nix/store/qrk6cndaf867z1blcfa9hpxrlar265j7-gnugrep-2.21/bin/egrep -v '(~|\.bak)$'
+ unset KDE_FULL_SESSION
+ /nix/store/bl3537xph6cvr4iga2gzflj4lj2f2kj6-xprop-1.2.2/bin/xprop -root -remove KDE_FULL_SESSION
/nix/store/bl3537xph6cvr4iga2gzflj4lj2f2kj6-xprop-1.2.2/bin/xprop:  no such property "KDE_FULL_SESSION"
+ unset KDE_SESSION_VERSION
+ /nix/store/bl3537xph6cvr4iga2gzflj4lj2f2kj6-xprop-1.2.2/bin/xprop -root -remove KDE_SESSION_VERSION
/nix/store/bl3537xph6cvr4iga2gzflj4lj2f2kj6-xprop-1.2.2/bin/xprop:  no such property "KDE_SESSION_VERSION"
+ unset KDE_SESSION_UID
+ echo 'startkde: Done.'
startkde: Done.
```
