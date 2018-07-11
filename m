From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libyaml: 0.1.7 -> 0.2.1
Date: Wed, 11 Jul 2018 20:10:42 +0000
Message-ID: <43190.c404294870@nixpkgs.nixlore.dev>
In-Reply-To: <43190@nixpkgs.nixlore.dev>
References: <43190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43190#issuecomment-404294870
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43190&attempt_id=796752d3-af33-46ad-b5ad-0588897ee782)

Attempted: libyaml

Partial log (click to expand)
```
make[2]: Leaving directory '/build/yaml-0.2.1/tests'
make[1]: Leaving directory '/build/yaml-0.2.1/tests'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0nlbph7ralc62rbc5lblmwyp6g731633-libyaml-0.2.1
shrinking /nix/store/0nlbph7ralc62rbc5lblmwyp6g731633-libyaml-0.2.1/lib/libyaml-0.so.2.0.5
strip is /nix/store/h0nc84ybvb8g724fwysvcghh1675wjli-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0nlbph7ralc62rbc5lblmwyp6g731633-libyaml-0.2.1/lib
patching script interpreter paths in /nix/store/0nlbph7ralc62rbc5lblmwyp6g731633-libyaml-0.2.1
checking for references to /build in /nix/store/0nlbph7ralc62rbc5lblmwyp6g731633-libyaml-0.2.1...
/nix/store/0nlbph7ralc62rbc5lblmwyp6g731633-libyaml-0.2.1
```
