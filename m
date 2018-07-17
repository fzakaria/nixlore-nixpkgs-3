From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sdcc, gputils: add gputils
Date: Tue, 17 Jul 2018 16:56:06 +0000
Message-ID: <43673.c405652706@nixpkgs.nixlore.dev>
In-Reply-To: <43673@nixpkgs.nixlore.dev>
References: <43673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43673#issuecomment-405652706
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43673&attempt_id=6e71b56e-d2bb-4ecf-b42b-e1d6ff4ba872)

Attempted: gputils, sdcc

Partial log (click to expand)
```
shrinking /nix/store/vr6pmsn5mcs58i04smddd4jyg5m767za-sdcc-3.7.0/bin/shc08
shrinking /nix/store/vr6pmsn5mcs58i04smddd4jyg5m767za-sdcc-3.7.0/bin/stlcs
shrinking /nix/store/vr6pmsn5mcs58i04smddd4jyg5m767za-sdcc-3.7.0/bin/sz80
shrinking /nix/store/vr6pmsn5mcs58i04smddd4jyg5m767za-sdcc-3.7.0/bin/s51
shrinking /nix/store/vr6pmsn5mcs58i04smddd4jyg5m767za-sdcc-3.7.0/bin/sdcdb
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vr6pmsn5mcs58i04smddd4jyg5m767za-sdcc-3.7.0/bin
patching script interpreter paths in /nix/store/vr6pmsn5mcs58i04smddd4jyg5m767za-sdcc-3.7.0
/nix/store/vr6pmsn5mcs58i04smddd4jyg5m767za-sdcc-3.7.0/share/sdcc/lib/src/pic16/libio/mkmk.sh: interpreter directive changed from "/bin/sh" to "/nix/store/3swzdhnphnbxjcyx2bkk1gh9k8gi3kl6-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/vr6pmsn5mcs58i04smddd4jyg5m767za-sdcc-3.7.0...
```
