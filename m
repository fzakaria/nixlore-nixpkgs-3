From: "Liamolucko" <Liamolucko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libftdi1: fix Darwin build
Date: Fri, 01 Jan 2027 10:52:59 +0000
Message-ID: <610027.c8279332579@nixpkgs.nixlore.dev>
In-Reply-To: <610027@nixpkgs.nixlore.dev>
References: <610027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610027#issuecomment-8279332579
X-GitHub-Login: Liamolucko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 610027`
Commit: `e98a86fe1b1e3f19e4933aebb34566196c872d65`

---
### `x86_64-linux`

  ❌ 3 packages failed to build:

- depthcharge-tools
- python314Packages.sigrok
- python315Packages.sigrok

  ✅ 112 packages built:

- arachne-pnr
- audacious-plugins
- audacious
- bcu
- brainflow
- blackmagic
- cynthion (python314Packages.cynthion)
- collectd
- flashprog
- flashrom
- fujprog
- fw-ectool
- glasgow
- dvdstyler
- hyperion-ng
- icestorm
- imsprog
- indi-3rdparty.indi-mgen
- indi-3rdparty.indi-nightscape
- indi-3rdparty.indi-qsi
- indi-full-nonfree
- iottack
- jtag-remote-server
- avrdude
- go-away
- kodi (kodiPackages.kodi)
- kodi-gbm
- kodi-wayland
- kodiPackages.a4ksubtitles
- kodiPackages.archive_tool
- kodiPackages.iagl
- kodiPackages.inputstream-adaptive
- kodiPackages.inputstream-ffmpegdirect
- kodiPackages.inputstream-rtmp
- kodiPackages.invidious
- kodiPackages.joystick
- kodiPackages.kodi-platform
- kodiPackages.libretro
- klipper-firmware
- klipper-flash
- kodiPackages.libretro-2048
- kodiPackages.libretro-fuse
- kodiPackages.libretro-gw
- kodiPackages.libretro-mgba
- kodiPackages.libretro-nestopia
- kodiPackages.libretro-snes9x
- kodiPackages.netflix
- kodiPackages.libretro-genplus
- kodiPackages.orftvthek
- kodiPackages.pvr-hdhomerun
- kodiPackages.pvr-hts
- kodiPackages.screensaver-asteroids
- kodiPackages.pvr-iptvsimple
- kodiPackages.vfs-libarchive
- kodiPackages.vfs-rar
- kodiPackages.steam-controller
- kodiPackages.vfs-sftp
- kodiPackages.visualization-goom
- kodiPackages.visualization-fishbmc
- kodiPackages.pvr-vdr-vnsi
- kodiPackages.visualization-pictureit
- kodiPackages.visualization-projectm
- kodiPackages.visualization-matrix
- kodiPackages.visualization-shadertoy
- kodiPackages.visualization-waveform
- kodiPackages.visualization-spectrum
- libexsid
- libftdi1
- libsidplayfp
- libsigrok
- kodiPackages.visualization-starburst
- lirc (python314Packages.lirc)
- nextpnr
- kodiPackages.youtube
- libsigrok-sipeed
- nextpnrWithGui
- openocd
- openfpgaloader
- openocd-adi
- openocd-rp2040
- opentx
- paprefs
- pulseaudioFull
- pulseview
- python314Packages.brainflow
- python314Packages.pylibftdi
- ola
- python315Packages.lirc
- python315Packages.pylibftdi
- python315Packages.brainflow
- qlcplus
- qmmp
- qmk
- qmplay2 (qmplay2-qt6)
- qmplay2-qt5
- raspberrypi-eeprom
- ravedude
- rosegarden
- sd-mux-ctrl
- sidplayfp
- sigrok-cli
- smuview
- tinygo
- rhythmbox
- urjtag
- vboot-utils
- xc3sprog
- xine-ui
- ubootPythonTools.binman
- xpra
- x11docker
- xpraWithNvenc

---

Error logs: `x86_64-linux`

depthcharge-tools
<pre>Rewriting #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14 to #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
wrapping `/nix/store/34pqbjhagj23fwmbkqjmdlwwdz2z754k-depthcharge-tools-0.7.1/bin/mkdepthcharge&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
The &#x27;depthcharge-tools&#x27; derivation has version &#x27;0.7.1&#x27; but .dist-info/METADATA specifies version &#x27;0.6.3&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

python314Packages.sigrok
<pre>      |                                          PySet_Check
sigrok/core/classes_wrap.cpp:7696:47: error: ‘PyInt_AsLong’ was not declared in this scope; did you mean ‘PyLong_AsLong’?
 7696 |         return Glib::Variant&lt;guint64&gt;::create(PyInt_AsLong(input));
      |                                               ^~~~~~~~~~~~
      |                                               PyLong_AsLong
sigrok/core/classes_wrap.cpp:7705:46: error: ‘PyInt_Check’ was not declared in this scope; did you mean ‘PySet_Check’?
 7705 |     else if (type == G_VARIANT_TYPE_INT32 &amp;&amp; PyInt_Check(input))
      |                                              ^~~~~~~~~~~
      |                                              PySet_Check
sigrok/core/classes_wrap.cpp:7706:46: error: ‘PyInt_AsLong’ was not declared in this scope; did you mean ‘PyLong_AsLong’?
 7706 |         return Glib::Variant&lt;gint32&gt;::create(PyInt_AsLong(input));
      |                                              ^~~~~~~~~~~~
      |                                              PyLong_AsLong
sigrok/core/classes_wrap.cpp:7708:47: error: ‘PyInt_AsLong’ was not declared in this scope; did you mean ‘PyLong_AsLong’?
 7708 |         return Glib::Variant&lt;guint32&gt;::create(PyInt_AsLong(input));
      |                                               ^~~~~~~~~~~~
      |                                               PyLong_AsLong
error: Command &#x27;[&#x27;g++&#x27;, &#x27;-std=c++17&#x27;, &#x27;-g&#x27;, &#x27;-O2&#x27;, &#x27;-Wall&#x27;, &#x27;-Wextra&#x27;, &#x27;-I/nix/store/8pb87fnvyd428j78rd433xz7mggc88iy-glib-2.90.1-dev/include&#x27;, &#x27;-I/nix/store/8pb87fnvyd428j78rd433xz7mggc88iy-glib-2.90.1-dev/include/glib-2.0&#x27;, &#x27;-I/nix/store/qkhfkqd718l4xsikhsign59fcqhk11aa-glib-2.90.1/lib/glib-2.0/include&#x27;, &#x27;-I/nix/store/an4j9m81ya972fwgd0wbp9fb78ih59jc-glibmm-2.66.10-dev/include/glibmm-2.4&#x27;, &#x27;-I/nix/store/lb39mfvbbc4chj14yg6xmzswl4px2939-glibmm-2.66.10/lib/glibmm-2.4/include&#x27;, &#x27;-I/nix/store/fqafvzc01jb8rdpiybm1dx74xdiy9mc8-libsigc++-2.12.1-dev/include/sigc++-2.0&#x27;, &#x27;-I/nix/store/q068wb4ss66q2d93js85y4b5xi156mjn-libsigc++-2.12.1/lib/sigc++-2.0/include&#x27;, &#x27;-I/nix/store/8d9z92j5m613mdz0mxxxr45rqpwv9j5p-python3.14-pygobject-3.58.1-dev/include/pygobject-3.0&#x27;, &#x27;-I/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/include/python3.14&#x27;, &#x27;-fPIC&#x27;, &#x27;-I../../include&#x27;, &#x27;-I../cxx/include&#x27;, &#x27;-I../../include&#x27;, &#x27;-I../cxx/include&#x27;, &#x27;-I../..&#x27;, &#x27;-I/nix/store/1dvalhagx6mqwmsw1vm239wjrgd9j682-python3.14-numpy-2.5.5/lib/python3.14/site-packages/numpy/_core/include&#x27;, &#x27;-I/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/include/python3.14&#x27;, &#x27;-c&#x27;, &#x27;sigrok/core/classes_wrap.cpp&#x27;, &#x27;-o&#x27;, &#x27;build/temp.linux-x86_64-cpython-314/sigrok/core/classes_wrap.o&#x27;, &#x27;-Wno-uninitialized&#x27;]&#x27; returned non-zero exit status 1.
make[1]: *** [Makefile:6220: bindings/python/timestamp] Error 1
make: *** [Makefile:2304: all] Error 2</pre>

python315Packages.sigrok
<pre>      |                                          PySet_Check
sigrok/core/classes_wrap.cpp:7696:47: error: ‘PyInt_AsLong’ was not declared in this scope; did you mean ‘PyLong_AsLong’?
 7696 |         return Glib::Variant&lt;guint64&gt;::create(PyInt_AsLong(input));
      |                                               ^~~~~~~~~~~~
      |                                               PyLong_AsLong
sigrok/core/classes_wrap.cpp:7705:46: error: ‘PyInt_Check’ was not declared in this scope; did you mean ‘PySet_Check’?
 7705 |     else if (type == G_VARIANT_TYPE_INT32 &amp;&amp; PyInt_Check(input))
      |                                              ^~~~~~~~~~~
      |                                              PySet_Check
sigrok/core/classes_wrap.cpp:7706:46: error: ‘PyInt_AsLong’ was not declared in this scope; did you mean ‘PyLong_AsLong’?
 7706 |         return Glib::Variant&lt;gint32&gt;::create(PyInt_AsLong(input));
      |                                              ^~~~~~~~~~~~
      |                                              PyLong_AsLong
sigrok/core/classes_wrap.cpp:7708:47: error: ‘PyInt_AsLong’ was not declared in this scope; did you mean ‘PyLong_AsLong’?
 7708 |         return Glib::Variant&lt;guint32&gt;::create(PyInt_AsLong(input));
      |                                               ^~~~~~~~~~~~
      |                                               PyLong_AsLong
error: Command [&#x27;g++&#x27;, &#x27;-std=c++17&#x27;, &#x27;-g&#x27;, &#x27;-O2&#x27;, &#x27;-Wall&#x27;, &#x27;-Wextra&#x27;, &#x27;-I/nix/store/8pb87fnvyd428j78rd433xz7mggc88iy-glib-2.90.1-dev/include&#x27;, &#x27;-I/nix/store/8pb87fnvyd428j78rd433xz7mggc88iy-glib-2.90.1-dev/include/glib-2.0&#x27;, &#x27;-I/nix/store/qkhfkqd718l4xsikhsign59fcqhk11aa-glib-2.90.1/lib/glib-2.0/include&#x27;, &#x27;-I/nix/store/an4j9m81ya972fwgd0wbp9fb78ih59jc-glibmm-2.66.10-dev/include/glibmm-2.4&#x27;, &#x27;-I/nix/store/lb39mfvbbc4chj14yg6xmzswl4px2939-glibmm-2.66.10/lib/glibmm-2.4/include&#x27;, &#x27;-I/nix/store/fqafvzc01jb8rdpiybm1dx74xdiy9mc8-libsigc++-2.12.1-dev/include/sigc++-2.0&#x27;, &#x27;-I/nix/store/q068wb4ss66q2d93js85y4b5xi156mjn-libsigc++-2.12.1/lib/sigc++-2.0/include&#x27;, &#x27;-I/nix/store/x3nrn2k0bliq2r6h47yzgi6m2mca2n75-python3.15-pygobject-3.58.1-dev/include/pygobject-3.0&#x27;, &#x27;-I/nix/store/zrkyi8sbqcj61bfqqfij3xab7gsg71zm-python3-3.15.3/include/python3.15&#x27;, &#x27;-fPIC&#x27;, &#x27;-I../../include&#x27;, &#x27;-I../cxx/include&#x27;, &#x27;-I../../include&#x27;, &#x27;-I../cxx/include&#x27;, &#x27;-I../..&#x27;, &#x27;-I/nix/store/galrfrsci8c4444nqxiszgg8hynzy01g-python3.15-numpy-2.5.5/lib/python3.15/site-packages/numpy/_core/include&#x27;, &#x27;-I/nix/store/zrkyi8sbqcj61bfqqfij3xab7gsg71zm-python3-3.15.3/include/python3.15&#x27;, &#x27;-c&#x27;, &#x27;sigrok/core/classes_wrap.cpp&#x27;, &#x27;-o&#x27;, &#x27;build/temp.linux-x86_64-cpython-315/sigrok/core/classes_wrap.o&#x27;, &#x27;-Wno-uninitialized&#x27;] returned non-zero exit status 1.
make[1]: *** [Makefile:6220: bindings/python/timestamp] Error 1
make: *** [Makefile:2304: all] Error 2</pre>
