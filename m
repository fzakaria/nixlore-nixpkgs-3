From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codimd: update patch and fix test
Date: Mon, 08 Oct 2018 20:52:33 +0000
Message-ID: <48075.c427975370@nixpkgs.nixlore.dev>
In-Reply-To: <48075@nixpkgs.nixlore.dev>
References: <48075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48075#issuecomment-427975370
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48075&attempt_id=b3cc6f7f-0a7f-4332-bccc-996a75eeaf5c)

Attempted: codimd

Partial log (click to expand)
```
            + 2 hidden modules
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6k6v1jlifp41dzh27d2dzzfx0z1z4pr1-codimd-1.2.0
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6k6v1jlifp41dzh27d2dzzfx0z1z4pr1-codimd-1.2.0/lib  /nix/store/6k6v1jlifp41dzh27d2dzzfx0z1z4pr1-codimd-1.2.0/bin
patching script interpreter paths in /nix/store/6k6v1jlifp41dzh27d2dzzfx0z1z4pr1-codimd-1.2.0
/nix/store/6k6v1jlifp41dzh27d2dzzfx0z1z4pr1-codimd-1.2.0/bin/manage_users: interpreter directive changed from "/usr/bin/env node" to "/nix/store/97sc9in4rx7nix11x40ibyjqrx2mbmpc-nodejs-6.14.4/bin/node"
checking for references to /build in /nix/store/6k6v1jlifp41dzh27d2dzzfx0z1z4pr1-codimd-1.2.0...
/nix/store/6k6v1jlifp41dzh27d2dzzfx0z1z4pr1-codimd-1.2.0
```
