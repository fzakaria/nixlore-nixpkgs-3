From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chirp: 20170714 -> 20180325
Date: Wed, 28 Mar 2018 15:36:07 +0000
Message-ID: <38006.c376931619@nixpkgs.nixlore.dev>
In-Reply-To: <38006@nixpkgs.nixlore.dev>
References: <38006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38006#issuecomment-376931619
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38006&attempt_id=6ad3ce2f-e144-4119-bd69-fc07a3c0ad3c)

Attempted: chirp

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/z3vgp5x3pipyd1aw0j8klcnyrq352njv-chirp-daily-20180325
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/z3vgp5x3pipyd1aw0j8klcnyrq352njv-chirp-daily-20180325/bin
patching script interpreter paths in /nix/store/z3vgp5x3pipyd1aw0j8klcnyrq352njv-chirp-daily-20180325
/nix/store/z3vgp5x3pipyd1aw0j8klcnyrq352njv-chirp-daily-20180325/share/chirp/chirpw: interpreter directive changed from "/usr/bin/env python" to "/nix/store/14z9xiiwdnks1pivrv2hml9cflwq2iw3-python-2.7.14/bin/python"
/nix/store/z3vgp5x3pipyd1aw0j8klcnyrq352njv-chirp-daily-20180325/share/chirp/rpttool: interpreter directive changed from "/usr/bin/env python" to "/nix/store/14z9xiiwdnks1pivrv2hml9cflwq2iw3-python-2.7.14/bin/python"
checking for references to /build in /nix/store/z3vgp5x3pipyd1aw0j8klcnyrq352njv-chirp-daily-20180325...
/nix/store/z3vgp5x3pipyd1aw0j8klcnyrq352njv-chirp-daily-20180325
```
