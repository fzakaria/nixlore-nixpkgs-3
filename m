From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Recent build failures, .la files missing libdirs
Date: Thu, 19 Jun 2014 09:03:22 +0000
Message-ID: <3014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3014
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See http://hydra.nixos.org/build/11993881/log/tail-reload :

```
[pbuilding gnome-clocks
[q  CCLD     gnome-clocks
/nix/store/bzvdg7g74rkw7p3zw3mqpp7ynnq4mxf1-binutils-2.23.1/bin/ld: cannot find -logg
collect2: error: ld returned 1 exit status
make[2]: *** [gnome-clocks] Error 1
make[2]: Leaving directory `/tmp/nix-build-gnome-clocks-3.10.1.drv-0/gnome-clocks-3.10.1'
[qmake[1]: *** [all-recursive] Error 1
make[1]: Leaving directory `/tmp/nix-build-gnome-clocks-3.10.1.drv-0/gnome-clocks-3.10.1'
[qmake: *** [all] Error 2
[q[qbuilder for `/nix/store/ycnjl9g2gr73s5igiggc7dn6majmvya4-gnome-clocks-3.10.1.drv' failed with exit code 2
error: build of `/nix/store/ycnjl9g2gr73s5igiggc7dn6majmvya4-gnome-clocks-3.10.1.drv' failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3014
