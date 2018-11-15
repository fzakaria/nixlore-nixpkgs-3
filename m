From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] solc: 0.4.25 -> 0.5.0
Date: Thu, 15 Nov 2018 22:03:49 +0000
Message-ID: <50324.c439206765@nixpkgs.nixlore.dev>
In-Reply-To: <50324@nixpkgs.nixlore.dev>
References: <50324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50324#issuecomment-439206765
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50324&attempt_id=1d8f0acb-cb7c-419d-923b-ce2e72a90363)

Attempted: solc

Partial log (click to expand)
```
shrinking /nix/store/6dxyvp5k929kag0xvz44jp23vari934q-solc-0.5.0/bin/lllc
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6dxyvp5k929kag0xvz44jp23vari934q-solc-0.5.0/lib  /nix/store/6dxyvp5k929kag0xvz44jp23vari934q-solc-0.5.0/bin
patching script interpreter paths in /nix/store/6dxyvp5k929kag0xvz44jp23vari934q-solc-0.5.0
checking for references to /build in /nix/store/6dxyvp5k929kag0xvz44jp23vari934q-solc-0.5.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/paj376wsb1zrnf4kl03lhm6xb4fzr7zq-solc-0.5.0-dev
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/paj376wsb1zrnf4kl03lhm6xb4fzr7zq-solc-0.5.0-dev
checking for references to /build in /nix/store/paj376wsb1zrnf4kl03lhm6xb4fzr7zq-solc-0.5.0-dev...
/nix/store/6dxyvp5k929kag0xvz44jp23vari934q-solc-0.5.0
```
