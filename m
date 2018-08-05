From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Make python{2,3} version explicit
Date: Sun, 05 Aug 2018 15:56:51 +0000
Message-ID: <44446.c410529437@nixpkgs.nixlore.dev>
In-Reply-To: <44446@nixpkgs.nixlore.dev>
References: <44446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44446#issuecomment-410529437
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44446&attempt_id=7127f95d-6250-405f-afdb-e628d4a43dcb)

Attempted: searx

Partial log (click to expand)
```
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed searx-0.14.0
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/p3b982gscfmrs7hzcyw9ayv4ayw9zgxb-searx-0.14.0
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p3b982gscfmrs7hzcyw9ayv4ayw9zgxb-searx-0.14.0/lib  /nix/store/p3b982gscfmrs7hzcyw9ayv4ayw9zgxb-searx-0.14.0/bin
patching script interpreter paths in /nix/store/p3b982gscfmrs7hzcyw9ayv4ayw9zgxb-searx-0.14.0
checking for references to /build in /nix/store/p3b982gscfmrs7hzcyw9ayv4ayw9zgxb-searx-0.14.0...
wrapping `/nix/store/p3b982gscfmrs7hzcyw9ayv4ayw9zgxb-searx-0.14.0/bin/searx-run'...
```
