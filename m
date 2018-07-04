From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elfutils: 0.172 -> 0.173
Date: Wed, 04 Jul 2018 21:29:29 +0000
Message-ID: <43031.c402561793@nixpkgs.nixlore.dev>
In-Reply-To: <43031@nixpkgs.nixlore.dev>
References: <43031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43031#issuecomment-402561793
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43031&attempt_id=0b165558-11b9-4476-a871-0e1b3693c8be)

Attempted: elfutils

Partial log (click to expand)
```
shrinking /nix/store/nmml2vhzia58ji531a4q1j97rrj308yj-elfutils-0.173/bin/eu-elflint
shrinking /nix/store/nmml2vhzia58ji531a4q1j97rrj308yj-elfutils-0.173/bin/eu-elfcompress
shrinking /nix/store/nmml2vhzia58ji531a4q1j97rrj308yj-elfutils-0.173/bin/eu-strip
shrinking /nix/store/nmml2vhzia58ji531a4q1j97rrj308yj-elfutils-0.173/bin/eu-strings
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nmml2vhzia58ji531a4q1j97rrj308yj-elfutils-0.173/lib  /nix/store/nmml2vhzia58ji531a4q1j97rrj308yj-elfutils-0.173/bin
patching script interpreter paths in /nix/store/nmml2vhzia58ji531a4q1j97rrj308yj-elfutils-0.173
/nix/store/nmml2vhzia58ji531a4q1j97rrj308yj-elfutils-0.173/bin/eu-make-debug-archive: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/nmml2vhzia58ji531a4q1j97rrj308yj-elfutils-0.173...
/nix/store/nmml2vhzia58ji531a4q1j97rrj308yj-elfutils-0.173
```
