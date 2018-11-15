From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freesweep: use fetchFromGitHub instead of fetchurl as per #32997
Date: Thu, 15 Nov 2018 07:32:49 +0000
Message-ID: <50388.c438944888@nixpkgs.nixlore.dev>
In-Reply-To: <50388@nixpkgs.nixlore.dev>
References: <50388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50388#issuecomment-438944888
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50388&attempt_id=8fb9b768-2e2f-4bba-be7b-08885a7324ec)

Attempted: freesweep

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7xn3416danyrhjckqxxqc7rknrgibhkg-freesweep-1.0.1
shrinking /nix/store/7xn3416danyrhjckqxxqc7rknrgibhkg-freesweep-1.0.1/bin/freesweep
gzipping man pages under /nix/store/7xn3416danyrhjckqxxqc7rknrgibhkg-freesweep-1.0.1/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7xn3416danyrhjckqxxqc7rknrgibhkg-freesweep-1.0.1/bin
patching script interpreter paths in /nix/store/7xn3416danyrhjckqxxqc7rknrgibhkg-freesweep-1.0.1
checking for references to /build in /nix/store/7xn3416danyrhjckqxxqc7rknrgibhkg-freesweep-1.0.1...
/nix/store/7xn3416danyrhjckqxxqc7rknrgibhkg-freesweep-1.0.1
```
