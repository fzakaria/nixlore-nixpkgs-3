From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fatsort: 1.4.2.439 -> 1.5.0.456
Date: Tue, 16 Oct 2018 05:38:50 +0000
Message-ID: <48515.c430107413@nixpkgs.nixlore.dev>
In-Reply-To: <48515@nixpkgs.nixlore.dev>
References: <48515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48515#issuecomment-430107413
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48515&attempt_id=1921da71-3d04-4735-b637-fa54690fa8a3)

Attempted: fatsort

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/b13frfmylvhnz74n79d3pbiirz6hz3kn-fatsort-1.5.0.456
shrinking /nix/store/b13frfmylvhnz74n79d3pbiirz6hz3kn-fatsort-1.5.0.456/sbin/fatsort
gzipping man pages under /nix/store/b13frfmylvhnz74n79d3pbiirz6hz3kn-fatsort-1.5.0.456/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b13frfmylvhnz74n79d3pbiirz6hz3kn-fatsort-1.5.0.456/sbin
patching script interpreter paths in /nix/store/b13frfmylvhnz74n79d3pbiirz6hz3kn-fatsort-1.5.0.456
checking for references to /build in /nix/store/b13frfmylvhnz74n79d3pbiirz6hz3kn-fatsort-1.5.0.456...
moving /nix/store/b13frfmylvhnz74n79d3pbiirz6hz3kn-fatsort-1.5.0.456/sbin/* to /nix/store/b13frfmylvhnz74n79d3pbiirz6hz3kn-fatsort-1.5.0.456/bin
/nix/store/b13frfmylvhnz74n79d3pbiirz6hz3kn-fatsort-1.5.0.456
```
