From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-tools: 0.0.20180904 -> 0.0.20180918
Date: Thu, 20 Sep 2018 05:53:57 +0000
Message-ID: <46933.c423048820@nixpkgs.nixlore.dev>
In-Reply-To: <46933@nixpkgs.nixlore.dev>
References: <46933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46933#issuecomment-423048820
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46933&attempt_id=20f3e7a9-9dbd-46de-91cb-a162e3a5fab8)

Attempted: wireguard-tools

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yywhskyswy7k5gc2idy8sspp8z7kfpkn-wireguard-tools-0.0.20180918
shrinking /nix/store/yywhskyswy7k5gc2idy8sspp8z7kfpkn-wireguard-tools-0.0.20180918/bin/wg
gzipping man pages under /nix/store/yywhskyswy7k5gc2idy8sspp8z7kfpkn-wireguard-tools-0.0.20180918/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yywhskyswy7k5gc2idy8sspp8z7kfpkn-wireguard-tools-0.0.20180918/lib  /nix/store/yywhskyswy7k5gc2idy8sspp8z7kfpkn-wireguard-tools-0.0.20180918/bin
patching script interpreter paths in /nix/store/yywhskyswy7k5gc2idy8sspp8z7kfpkn-wireguard-tools-0.0.20180918
/nix/store/yywhskyswy7k5gc2idy8sspp8z7kfpkn-wireguard-tools-0.0.20180918/bin/wg-quick: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/yywhskyswy7k5gc2idy8sspp8z7kfpkn-wireguard-tools-0.0.20180918...
/nix/store/yywhskyswy7k5gc2idy8sspp8z7kfpkn-wireguard-tools-0.0.20180918
```
