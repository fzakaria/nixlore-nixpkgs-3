From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libyaml: 0.1.7 -> 0.2.1
Date: Sun, 08 Jul 2018 07:03:59 +0000
Message-ID: <43190.c403267518@nixpkgs.nixlore.dev>
In-Reply-To: <43190@nixpkgs.nixlore.dev>
References: <43190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43190#issuecomment-403267518
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43190&attempt_id=67487a39-c38a-4cd6-970f-e4eb71034b7b)

Attempted: libyaml

Partial log (click to expand)
```
make[2]: Leaving directory '/build/yaml-0.2.1/tests'
make[1]: Leaving directory '/build/yaml-0.2.1/tests'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bn221ypclyhac7pzicwf0kj7b6g03d4v-libyaml-0.2.1
shrinking /nix/store/bn221ypclyhac7pzicwf0kj7b6g03d4v-libyaml-0.2.1/lib/libyaml-0.so.2.0.5
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bn221ypclyhac7pzicwf0kj7b6g03d4v-libyaml-0.2.1/lib
patching script interpreter paths in /nix/store/bn221ypclyhac7pzicwf0kj7b6g03d4v-libyaml-0.2.1
checking for references to /build in /nix/store/bn221ypclyhac7pzicwf0kj7b6g03d4v-libyaml-0.2.1...
/nix/store/bn221ypclyhac7pzicwf0kj7b6g03d4v-libyaml-0.2.1
```
