From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svtplay-dl: 1.9.11 -> 2.1
Date: Sun, 04 Nov 2018 23:23:59 +0000
Message-ID: <49767.c435718509@nixpkgs.nixlore.dev>
In-Reply-To: <49767@nixpkgs.nixlore.dev>
References: <49767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49767#issuecomment-435718509
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49767&attempt_id=9e602c7d-e0c3-44fe-a3e3-aae9276a313c)

Attempted: svtplay-dl

Partial log (click to expand)
```
mv -f lib/svtplay-dl .
install -d /nix/store/fxh66i14dkkz5qy16wpsq3b98nwysgj6-svtplay-dl-2.1/bin
install -m 755 svtplay-dl /nix/store/fxh66i14dkkz5qy16wpsq3b98nwysgj6-svtplay-dl-2.1/bin
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fxh66i14dkkz5qy16wpsq3b98nwysgj6-svtplay-dl-2.1
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fxh66i14dkkz5qy16wpsq3b98nwysgj6-svtplay-dl-2.1/bin
patching script interpreter paths in /nix/store/fxh66i14dkkz5qy16wpsq3b98nwysgj6-svtplay-dl-2.1
checking for references to /build in /nix/store/fxh66i14dkkz5qy16wpsq3b98nwysgj6-svtplay-dl-2.1...
/nix/store/fxh66i14dkkz5qy16wpsq3b98nwysgj6-svtplay-dl-2.1
```
