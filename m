From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] praat: 6.0.42 -> 6.0.43
Date: Thu, 20 Sep 2018 14:21:54 +0000
Message-ID: <46974.c423202014@nixpkgs.nixlore.dev>
In-Reply-To: <46974@nixpkgs.nixlore.dev>
References: <46974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46974#issuecomment-423202014
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46974&attempt_id=7c00f6e1-f8f7-4e08-a6a3-67d7c08882c3)

Attempted: praat

Partial log (click to expand)
```
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2iwn7pmks5fygfy2grfl56923ldwif5c-praat-6.0.43
shrinking /nix/store/2iwn7pmks5fygfy2grfl56923ldwif5c-praat-6.0.43/bin/praat
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2iwn7pmks5fygfy2grfl56923ldwif5c-praat-6.0.43/bin
patching script interpreter paths in /nix/store/2iwn7pmks5fygfy2grfl56923ldwif5c-praat-6.0.43
checking for references to /build in /nix/store/2iwn7pmks5fygfy2grfl56923ldwif5c-praat-6.0.43...
/nix/store/2iwn7pmks5fygfy2grfl56923ldwif5c-praat-6.0.43
```
