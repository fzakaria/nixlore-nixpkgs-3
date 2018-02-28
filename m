From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: 3.12.0 -> 3.13.0
Date: Wed, 28 Feb 2018 05:13:19 +0000
Message-ID: <36091.c369123977@nixpkgs.nixlore.dev>
In-Reply-To: <36091@nixpkgs.nixlore.dev>
References: <36091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36091#issuecomment-369123977
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36091&attempt_id=721d7cf3-e51e-4558-8d4f-22ea44012204)

Partial log (click to expand)
```
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/g2mvkgm9hlj42cmazfard1vgx0yszfsd-wolfssl-3.13.0-dev/lib  /nix/store/g2mvkgm9hlj42cmazfard1vgx0yszfsd-wolfssl-3.13.0-dev/bin
patching script interpreter paths in /nix/store/g2mvkgm9hlj42cmazfard1vgx0yszfsd-wolfssl-3.13.0-dev
/nix/store/g2mvkgm9hlj42cmazfard1vgx0yszfsd-wolfssl-3.13.0-dev/bin/wolfssl-config: interpreter directive changed from " /bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/1r8g91mcfgwydnyj9xw2jd35cikrgawh-wolfssl-3.13.0-doc
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ms75qv6fkv3a9rb0kxphd9r7y3qwkbji-wolfssl-3.13.0-lib/lib
patching script interpreter paths in /nix/store/ms75qv6fkv3a9rb0kxphd9r7y3qwkbji-wolfssl-3.13.0-lib
/nix/store/ggj4b8plgkwscnp15r675h4icqndhxb8-wolfssl-3.13.0
```
