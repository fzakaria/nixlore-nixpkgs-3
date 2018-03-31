From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrum-ltc: 3.0.6.2 -> 3.1.2.1
Date: Sat, 31 Mar 2018 20:00:35 +0000
Message-ID: <38250.c377719301@nixpkgs.nixlore.dev>
In-Reply-To: <38250@nixpkgs.nixlore.dev>
References: <38250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38250#issuecomment-377719301
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38250&attempt_id=a464c20d-e566-4f7e-bb9f-9f740fef304f)

Attempted: electrum-ltc

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/01743lqqy8qxmygc7rk86h14089v8ijx-electrum-ltc-3.1.2.1
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/01743lqqy8qxmygc7rk86h14089v8ijx-electrum-ltc-3.1.2.1/lib  /nix/store/01743lqqy8qxmygc7rk86h14089v8ijx-electrum-ltc-3.1.2.1/bin
patching script interpreter paths in /nix/store/01743lqqy8qxmygc7rk86h14089v8ijx-electrum-ltc-3.1.2.1
checking for references to /build in /nix/store/01743lqqy8qxmygc7rk86h14089v8ijx-electrum-ltc-3.1.2.1...
wrapping `/nix/store/01743lqqy8qxmygc7rk86h14089v8ijx-electrum-ltc-3.1.2.1/bin/electrum-ltc'...
running install tests
postPatchMkspecs
```
