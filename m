From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gimp: bad interpreter
Date: Wed, 03 Jun 2020 07:46:30 +0000
Message-ID: <60937.c638023388@nixpkgs.nixlore.dev>
In-Reply-To: <60937@nixpkgs.nixlore.dev>
References: <60937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60937#issuecomment-638023388
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still important to me. This is the current console output:
```
GIMP-Warning: Bad interpreter referenced in interpreter file /nix/store/5c91dah385gn70blsn6i5rzncqj3ks0y-gimp-with-plugins-2.10.18/lib/gimp/2.0/interpreters/pygimp.interp: python2

GIMP-Warning: Bad binary format string in interpreter file /nix/store/5c91dah385gn70blsn6i5rzncqj3ks0y-gimp-with-plugins-2.10.18/lib/gimp/2.0/interpreters/pygimp.interp

Traceback (most recent call last):
  File "/nix/store/3hsppxikcvwhwq1z3bjfjkmjxv97qy91-gimp-2.10.18/lib/gimp/2.0/plug-ins/spyro_plus/.spyro_plus.py-wrapped", line 23, in <module>
    import gimpui
  File "/nix/store/5c91dah385gn70blsn6i5rzncqj3ks0y-gimp-with-plugins-2.10.18/lib/gimp/2.0/python/gimpui.py", line 33, in <module>
    import gtk, gobject, gimp, gimpcolor
ImportError: No module named gtk
/nix/store/5c91dah385gn70blsn6i5rzncqj3ks0y-gimp-with-plugins-2.10.18/bin/.gimp-2.10-wrapped_: LibGimpBase-WARNING: .gimp-2.10-wrapped_: gimp_wire_read(): error
Plug-in "script-fu"
(/nix/store/5c91dah385gn70blsn6i5rzncqj3ks0y-gimp-with-plugins-2.10.18/lib/gimp/2.0/plug-ins/script-fu/script-fu) is installing procedure "script-fu-anim-lightning" with a full menu path "<Toolbox>/Xtns/Anim/Lightning" as menu label, this deprecated and will be an error in GIMP 3.0
Plug-in "script-fu"
(/nix/store/5c91dah385gn70blsn6i5rzncqj3ks0y-gimp-with-plugins-2.10.18/lib/gimp/2.0/plug-ins/script-fu/script-fu) is installing procedure "script-fu-lightning" with a full menu path "<Toolbox>/Xtns/Patterns/Lightning" as menu label, this deprecated and will be an error in GIMP 3.0
```
