From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] munge: 0.5.12 -> 0.5.13
Date: Wed, 28 Feb 2018 02:16:58 +0000
Message-ID: <35911.c369097648@nixpkgs.nixlore.dev>
In-Reply-To: <35911@nixpkgs.nixlore.dev>
References: <35911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35911#issuecomment-369097648
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35911&attempt_id=6552e8fc-af2c-4fe0-9970-f7201ff2de0d)

Partial log (click to expand)
```
shrinking /nix/store/lgayw7d562299m06kmdp15zb35j9r0gg-munge-0.5.13/bin/munge
shrinking /nix/store/lgayw7d562299m06kmdp15zb35j9r0gg-munge-0.5.13/bin/remunge
shrinking /nix/store/lgayw7d562299m06kmdp15zb35j9r0gg-munge-0.5.13/lib/libmunge.so.2.0.0
gzipping man pages under /nix/store/lgayw7d562299m06kmdp15zb35j9r0gg-munge-0.5.13/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/lgayw7d562299m06kmdp15zb35j9r0gg-munge-0.5.13/lib  /nix/store/lgayw7d562299m06kmdp15zb35j9r0gg-munge-0.5.13/bin  /nix/store/lgayw7d562299m06kmdp15zb35j9r0gg-munge-0.5.13/sbin 
patching script interpreter paths in /nix/store/lgayw7d562299m06kmdp15zb35j9r0gg-munge-0.5.13
checking for references to /tmp/nix-build-munge-0.5.13.drv-0 in /nix/store/lgayw7d562299m06kmdp15zb35j9r0gg-munge-0.5.13...
moving /nix/store/lgayw7d562299m06kmdp15zb35j9r0gg-munge-0.5.13/sbin/* to /nix/store/lgayw7d562299m06kmdp15zb35j9r0gg-munge-0.5.13/bin
/nix/store/lgayw7d562299m06kmdp15zb35j9r0gg-munge-0.5.13
```
