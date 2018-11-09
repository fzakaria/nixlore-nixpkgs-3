From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlterm: 3.8.6 -> 3.8.7
Date: Fri, 09 Nov 2018 19:26:17 +0000
Message-ID: <50053.c437468377@nixpkgs.nixlore.dev>
In-Reply-To: <50053@nixpkgs.nixlore.dev>
References: <50053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50053#issuecomment-437468377
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50053&attempt_id=3f981c04-5834-4462-92c2-012bc2d18396)

Attempted: mlterm

Partial log (click to expand)
```
shrinking /nix/store/pwvacrw32l22sasvlckbz5hwmqn6mjxc-mlterm-3.8.7/lib/mef/libmef_kokr.so
shrinking /nix/store/pwvacrw32l22sasvlckbz5hwmqn6mjxc-mlterm-3.8.7/lib/mef/libmef_jajp.so
shrinking /nix/store/pwvacrw32l22sasvlckbz5hwmqn6mjxc-mlterm-3.8.7/lib/libmef.so.2.0.0
shrinking /nix/store/pwvacrw32l22sasvlckbz5hwmqn6mjxc-mlterm-3.8.7/lib/libpobl.so.1.0.0
gzipping man pages under /nix/store/pwvacrw32l22sasvlckbz5hwmqn6mjxc-mlterm-3.8.7/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pwvacrw32l22sasvlckbz5hwmqn6mjxc-mlterm-3.8.7/lib  /nix/store/pwvacrw32l22sasvlckbz5hwmqn6mjxc-mlterm-3.8.7/libexec  /nix/store/pwvacrw32l22sasvlckbz5hwmqn6mjxc-mlterm-3.8.7/bin
patching script interpreter paths in /nix/store/pwvacrw32l22sasvlckbz5hwmqn6mjxc-mlterm-3.8.7
checking for references to /build in /nix/store/pwvacrw32l22sasvlckbz5hwmqn6mjxc-mlterm-3.8.7...
/nix/store/pwvacrw32l22sasvlckbz5hwmqn6mjxc-mlterm-3.8.7
```
