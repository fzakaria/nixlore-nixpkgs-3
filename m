From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmime3: 3.2.0 -> 3.2.1, enable tests, now uses libidn2
Date: Mon, 29 Oct 2018 13:11:19 +0000
Message-ID: <49390.c433903971@nixpkgs.nixlore.dev>
In-Reply-To: <49390@nixpkgs.nixlore.dev>
References: <49390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49390#issuecomment-433903971
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49390&attempt_id=5683efd4-9056-4ff3-a3fb-2f5fb55cca77)

Attempted: gmime3

Partial log (click to expand)
```
shrinking /nix/store/lqs9n17dzrhxk9agfhwfk5ssnqh6yfa6-gmime-3.2.1/lib/libgmime-3.0.so.0.201.0
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lqs9n17dzrhxk9agfhwfk5ssnqh6yfa6-gmime-3.2.1/lib
patching script interpreter paths in /nix/store/lqs9n17dzrhxk9agfhwfk5ssnqh6yfa6-gmime-3.2.1
checking for references to /build in /nix/store/lqs9n17dzrhxk9agfhwfk5ssnqh6yfa6-gmime-3.2.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/hfqdls2mniwgpl0z9rzdvvbxf5ylb496-gmime-3.2.1-dev
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hfqdls2mniwgpl0z9rzdvvbxf5ylb496-gmime-3.2.1-dev/lib
patching script interpreter paths in /nix/store/hfqdls2mniwgpl0z9rzdvvbxf5ylb496-gmime-3.2.1-dev
checking for references to /build in /nix/store/hfqdls2mniwgpl0z9rzdvvbxf5ylb496-gmime-3.2.1-dev...
```
