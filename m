From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libyaml: 0.1.7 -> 0.2.1
Date: Wed, 11 Jul 2018 16:25:05 +0000
Message-ID: <43190.c404230530@nixpkgs.nixlore.dev>
In-Reply-To: <43190@nixpkgs.nixlore.dev>
References: <43190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43190#issuecomment-404230530
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43190&attempt_id=7a2633d4-7983-4777-9a6c-1bf1e5fc5759)

Attempted: libyaml

Partial log (click to expand)
```
make[2]: Leaving directory '/tmp/nix-build-libyaml-0.2.1.drv-0/yaml-0.2.1/tests'
make[1]: Leaving directory '/tmp/nix-build-libyaml-0.2.1.drv-0/yaml-0.2.1/tests'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9ym81v00rgmijmzxlrcs9n1yck0jdiw6-libyaml-0.2.1
shrinking /nix/store/9ym81v00rgmijmzxlrcs9n1yck0jdiw6-libyaml-0.2.1/lib/libyaml-0.so.2.0.5
strip is /nix/store/fzsyclvxz1p2ia83caniy93v8cwarg0j-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9ym81v00rgmijmzxlrcs9n1yck0jdiw6-libyaml-0.2.1/lib 
patching script interpreter paths in /nix/store/9ym81v00rgmijmzxlrcs9n1yck0jdiw6-libyaml-0.2.1
checking for references to /tmp/nix-build-libyaml-0.2.1.drv-0 in /nix/store/9ym81v00rgmijmzxlrcs9n1yck0jdiw6-libyaml-0.2.1...
/nix/store/9ym81v00rgmijmzxlrcs9n1yck0jdiw6-libyaml-0.2.1
```
