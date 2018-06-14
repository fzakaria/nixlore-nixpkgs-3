From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput: 1.10.3 -> 1.11.0
Date: Thu, 14 Jun 2018 11:31:25 +0000
Message-ID: <41996.c397262813@nixpkgs.nixlore.dev>
In-Reply-To: <41996@nixpkgs.nixlore.dev>
References: <41996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41996#issuecomment-397262813
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41996&attempt_id=3dcd0b7d-040e-4837-b22c-184baa80420c)

Attempted: libinput

Partial log (click to expand)
```
/nix/store/plqwcg5413kvwl90vvb50yqr4w03blk0-libinput-1.11.0/libexec/libinput/libinput-measure-touchpad-pressure: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/a3wmlpgp6cy40d0wj9miy8n6qkysgxc7-python3-3.6.5/bin/python3"
/nix/store/plqwcg5413kvwl90vvb50yqr4w03blk0-libinput-1.11.0/libexec/libinput/libinput-measure-touchpad-tap: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/a3wmlpgp6cy40d0wj9miy8n6qkysgxc7-python3-3.6.5/bin/python3"
/nix/store/plqwcg5413kvwl90vvb50yqr4w03blk0-libinput-1.11.0/libexec/libinput/libinput-measure-fuzz: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/a3wmlpgp6cy40d0wj9miy8n6qkysgxc7-python3-3.6.5/bin/python3"
checking for references to /build in /nix/store/plqwcg5413kvwl90vvb50yqr4w03blk0-libinput-1.11.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/ibf4d4laqs8rpspa9wr0v8kxraq4nv21-libinput-1.11.0-dev
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ibf4d4laqs8rpspa9wr0v8kxraq4nv21-libinput-1.11.0-dev/lib
patching script interpreter paths in /nix/store/ibf4d4laqs8rpspa9wr0v8kxraq4nv21-libinput-1.11.0-dev
checking for references to /build in /nix/store/ibf4d4laqs8rpspa9wr0v8kxraq4nv21-libinput-1.11.0-dev...
/nix/store/plqwcg5413kvwl90vvb50yqr4w03blk0-libinput-1.11.0
```
