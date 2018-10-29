From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.trueskill: init at 0.4.5
Date: Mon, 29 Oct 2018 02:26:46 +0000
Message-ID: <49342.c433769624@nixpkgs.nixlore.dev>
In-Reply-To: <49342@nixpkgs.nixlore.dev>
References: <49342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49342#issuecomment-433769624
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49342&attempt_id=8a61a67a-1899-4cbb-88e7-e3ba935adfa0)

Attempted: python2Packages.trueskill, python3Packages.trueskill

Partial log (click to expand)
```
Successfully installed trueskill-0.4.5
/build/trueskill-0.4.5
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fsvr5lnpw212br6rsp7kgv7k6z48slpx-python3.6-trueskill-0.4.5
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fsvr5lnpw212br6rsp7kgv7k6z48slpx-python3.6-trueskill-0.4.5/lib
patching script interpreter paths in /nix/store/fsvr5lnpw212br6rsp7kgv7k6z48slpx-python3.6-trueskill-0.4.5
checking for references to /build in /nix/store/fsvr5lnpw212br6rsp7kgv7k6z48slpx-python3.6-trueskill-0.4.5...
/nix/store/17x8va1mzmgk90lw7a36dkir9nhvf71j-python2.7-trueskill-0.4.5
/nix/store/fsvr5lnpw212br6rsp7kgv7k6z48slpx-python3.6-trueskill-0.4.5
```
