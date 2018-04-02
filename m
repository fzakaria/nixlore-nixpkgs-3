From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veracrypt: 1.21 -> 1.22
Date: Mon, 02 Apr 2018 13:45:02 +0000
Message-ID: <38331.c377932044@nixpkgs.nixlore.dev>
In-Reply-To: <38331@nixpkgs.nixlore.dev>
References: <38331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38331#issuecomment-377932044
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38331&attempt_id=7ded0637-3f2e-484a-bd68-27383806ea6e)

Attempted: veracrypt

Partial log (click to expand)
```
Linking veracrypt
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qsswii7nsqb6ly67mha33sbpnnjfzwg0-veracrypt-1.22
shrinking /nix/store/qsswii7nsqb6ly67mha33sbpnnjfzwg0-veracrypt-1.22/bin/veracrypt
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qsswii7nsqb6ly67mha33sbpnnjfzwg0-veracrypt-1.22/bin
patching script interpreter paths in /nix/store/qsswii7nsqb6ly67mha33sbpnnjfzwg0-veracrypt-1.22
checking for references to /build in /nix/store/qsswii7nsqb6ly67mha33sbpnnjfzwg0-veracrypt-1.22...
/nix/store/qsswii7nsqb6ly67mha33sbpnnjfzwg0-veracrypt-1.22
```
