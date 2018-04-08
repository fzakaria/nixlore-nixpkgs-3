From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccnet: 6.1.0 -> 6.1.7
Date: Sun, 08 Apr 2018 04:00:37 +0000
Message-ID: <38593.c379518329@nixpkgs.nixlore.dev>
In-Reply-To: <38593@nixpkgs.nixlore.dev>
References: <38593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38593#issuecomment-379518329
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38593&attempt_id=99060611-b134-4e01-b069-674274a5198a)

Attempted: ccnet

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/k091lsszgq3b14w97rs5nvwd9gh6n0bc-ccnet-6.1.7
shrinking /nix/store/k091lsszgq3b14w97rs5nvwd9gh6n0bc-ccnet-6.1.7/bin/ccnet-init
shrinking /nix/store/k091lsszgq3b14w97rs5nvwd9gh6n0bc-ccnet-6.1.7/bin/ccnet
shrinking /nix/store/k091lsszgq3b14w97rs5nvwd9gh6n0bc-ccnet-6.1.7/lib/libccnet.so.0.0.0
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/k091lsszgq3b14w97rs5nvwd9gh6n0bc-ccnet-6.1.7/lib  /nix/store/k091lsszgq3b14w97rs5nvwd9gh6n0bc-ccnet-6.1.7/bin
patching script interpreter paths in /nix/store/k091lsszgq3b14w97rs5nvwd9gh6n0bc-ccnet-6.1.7
checking for references to /build in /nix/store/k091lsszgq3b14w97rs5nvwd9gh6n0bc-ccnet-6.1.7...
/nix/store/k091lsszgq3b14w97rs5nvwd9gh6n0bc-ccnet-6.1.7
```
