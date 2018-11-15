From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.HashDiff: init at 0.010
Date: Thu, 15 Nov 2018 11:28:59 +0000
Message-ID: <50243.c439009196@nixpkgs.nixlore.dev>
In-Reply-To: <50243@nixpkgs.nixlore.dev>
References: <50243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50243#issuecomment-439009196
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50243&attempt_id=c481ac3b-dac9-49ad-be93-aec0b9f8a9c3)

Attempted: perlPackages.HashDiff

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8p1sv39jd0l8lxjb02k7vgpjdvfqbdb8-perl5.28.0-Hash-Diff-0.010/lib
patching script interpreter paths in /nix/store/8p1sv39jd0l8lxjb02k7vgpjdvfqbdb8-perl5.28.0-Hash-Diff-0.010
checking for references to /build in /nix/store/8p1sv39jd0l8lxjb02k7vgpjdvfqbdb8-perl5.28.0-Hash-Diff-0.010...
shrinking RPATHs of ELF executables and libraries in /nix/store/311ddzrmygyc9dms3ic2rdv5ivnps16q-perl5.28.0-Hash-Diff-0.010-devdoc
gzipping man pages under /nix/store/311ddzrmygyc9dms3ic2rdv5ivnps16q-perl5.28.0-Hash-Diff-0.010-devdoc/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/311ddzrmygyc9dms3ic2rdv5ivnps16q-perl5.28.0-Hash-Diff-0.010-devdoc
checking for references to /build in /nix/store/311ddzrmygyc9dms3ic2rdv5ivnps16q-perl5.28.0-Hash-Diff-0.010-devdoc...
/nix/store/8p1sv39jd0l8lxjb02k7vgpjdvfqbdb8-perl5.28.0-Hash-Diff-0.010
```
