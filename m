From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] click: init at 0.3.1
Date: Tue, 03 Apr 2018 06:16:58 +0000
Message-ID: <38225.c378139951@nixpkgs.nixlore.dev>
In-Reply-To: <38225@nixpkgs.nixlore.dev>
References: <38225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38225#issuecomment-378139951
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38225&attempt_id=cbdc5640-99cc-49c9-960e-a8dca9aae4c8)

Attempted: click

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/build'
cp: -r not specified; omitting directory 'target/release/.fingerprint'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3r0b27l87fwl1z53brv2645vgl2hpysb-click-0.3.1
shrinking /nix/store/3r0b27l87fwl1z53brv2645vgl2hpysb-click-0.3.1/bin/click
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3r0b27l87fwl1z53brv2645vgl2hpysb-click-0.3.1/bin
patching script interpreter paths in /nix/store/3r0b27l87fwl1z53brv2645vgl2hpysb-click-0.3.1
checking for references to /build in /nix/store/3r0b27l87fwl1z53brv2645vgl2hpysb-click-0.3.1...
/nix/store/3r0b27l87fwl1z53brv2645vgl2hpysb-click-0.3.1
```
