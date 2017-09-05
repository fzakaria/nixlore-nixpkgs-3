From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xflux-gui: 2016-09-21 -> 1.1.10
Date: Tue, 05 Sep 2017 14:17:26 +0000
Message-ID: <29015.c327189447@nixpkgs.nixlore.dev>
In-Reply-To: <29015@nixpkgs.nixlore.dev>
References: <29015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29015#issuecomment-327189447
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do I need a service/desktop environment to use fluxgui?
```console
$ /nix/store/ydagh41zyqadj1idch4vhhn7kqfnyjcm-xflux-gui-1.1.10/bin/fluxgui
Failed to contact configuration server; the most common cause is a missing or misconfigured D-Bus session bus daemon. See http://projects.gnome.org/gconf/ for information. (Details -  1: GetIOR failed: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.gnome.GConf was not provided by any .service files)
Critical error. Exiting.
Traceback (most recent call last):
  File "/nix/store/ydagh41zyqadj1idch4vhhn7kqfnyjcm-xflux-gui-1.1.10/bin/...fluxgui-wrapped-wrapped-wrapped", line 22, in <module>
    main()
  File "/nix/store/ydagh41zyqadj1idch4vhhn7kqfnyjcm-xflux-gui-1.1.10/lib/python2.7/site-packages/fluxgui/fluxapp.py", line 213, in main
    try:
  File "/nix/store/ydagh41zyqadj1idch4vhhn7kqfnyjcm-xflux-gui-1.1.10/lib/python2.7/site-packages/fluxgui/fluxapp.py", line 28, in __init__
    print "Critical error. Exiting."
  File "/nix/store/ydagh41zyqadj1idch4vhhn7kqfnyjcm-xflux-gui-1.1.10/lib/python2.7/site-packages/fluxgui/fluxapp.py", line 43, in exit
    try:
AttributeError: 'FluxGUI' object has no attribute 'xflux_controller'
Exception AttributeError: AttributeError("'FluxGUI' object has no attribute 'xflux_controller'",) in <bound method FluxGUI.__del__ of <fluxgui.fluxapp.FluxGUI object at 0x7fde31009990>> ignored
```
