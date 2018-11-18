From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.Nuitka: 0.6.0.4 -> 0.6.0.6
Date: Sun, 18 Nov 2018 22:26:43 +0000
Message-ID: <50633.c439731597@nixpkgs.nixlore.dev>
In-Reply-To: <50633@nixpkgs.nixlore.dev>
References: <50633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50633#issuecomment-439731597
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50633&attempt_id=cb6f24ca-3ef0-4690-9776-6a7cd8113f48)

Attempted: python36Packages.Nuitka

Partial log (click to expand)
```
  The scripts nuitka3 and nuitka3-run are installed in '/nix/store/7224n8ahsbsgjmqjpivirn8bij1j5b7g-python3.6-Nuitka-0.6.0.6/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed Nuitka-0.6.0.6
/private/tmp/nix-build-python3.6-Nuitka-0.6.0.6.drv-0/Nuitka-0.6.0.6
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/7224n8ahsbsgjmqjpivirn8bij1j5b7g-python3.6-Nuitka-0.6.0.6/lib  /nix/store/7224n8ahsbsgjmqjpivirn8bij1j5b7g-python3.6-Nuitka-0.6.0.6/bin
patching script interpreter paths in /nix/store/7224n8ahsbsgjmqjpivirn8bij1j5b7g-python3.6-Nuitka-0.6.0.6
wrapping `/nix/store/7224n8ahsbsgjmqjpivirn8bij1j5b7g-python3.6-Nuitka-0.6.0.6/bin/nuitka3'...
wrapping `/nix/store/7224n8ahsbsgjmqjpivirn8bij1j5b7g-python3.6-Nuitka-0.6.0.6/bin/nuitka3-run'...
```
