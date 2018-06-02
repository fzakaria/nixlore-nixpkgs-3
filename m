From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeronet: init at 0.6.2
Date: Sat, 02 Jun 2018 08:55:48 +0000
Message-ID: <40883.c394071386@nixpkgs.nixlore.dev>
In-Reply-To: <40883@nixpkgs.nixlore.dev>
References: <40883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40883#issuecomment-394071386
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40883&attempt_id=e825a5af-5be3-4df6-a214-2fed3168c688)

Attempted: zeronet

Partial log (click to expand)
```
Listing ./tools ...
Listing ./tools/coffee ...
Listing ./tools/tor ...
Compiling ./update.py ...
Compiling ./zeronet.py ...
installing
post-installation fixup
strip is /nix/store/r5mcn9vqq80v5pfqp45d7290cis7dwp4-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/nwdmga7cyl557la6wjplnilwvfjc2vr9-zeronet-0.6.2
/nix/store/nwdmga7cyl557la6wjplnilwvfjc2vr9-zeronet-0.6.2/share/zeronet.py: interpreter directive changed from "/usr/bin/env python2.7" to "/nix/store/q3ncxyf9ql0wffblk758a2790mjfvan6-python-2.7.15/bin/python2.7"
```
