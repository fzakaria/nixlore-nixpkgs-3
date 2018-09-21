From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipgrab: 3.6.9 -> 3.7.0
Date: Fri, 21 Sep 2018 00:08:18 +0000
Message-ID: <47082.c423373262@nixpkgs.nixlore.dev>
In-Reply-To: <47082@nixpkgs.nixlore.dev>
References: <47082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47082#issuecomment-423373262
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47082&attempt_id=86957c02-fcfc-4530-a9ef-c01b70b1a1b3)

Attempted: clipgrab

Partial log (click to expand)
```
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hdbpzil031bngika42h7d00aykncxyvg-clipgrab-3.7.0
shrinking /nix/store/hdbpzil031bngika42h7d00aykncxyvg-clipgrab-3.7.0/bin/clipgrab
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hdbpzil031bngika42h7d00aykncxyvg-clipgrab-3.7.0/bin
patching script interpreter paths in /nix/store/hdbpzil031bngika42h7d00aykncxyvg-clipgrab-3.7.0
checking for references to /build in /nix/store/hdbpzil031bngika42h7d00aykncxyvg-clipgrab-3.7.0...
/nix/store/hdbpzil031bngika42h7d00aykncxyvg-clipgrab-3.7.0
```
