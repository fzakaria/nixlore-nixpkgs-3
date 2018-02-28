From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysstat: 11.2.5 -> 11.7.2
Date: Wed, 28 Feb 2018 17:40:11 +0000
Message-ID: <36044.c369319943@nixpkgs.nixlore.dev>
In-Reply-To: <36044@nixpkgs.nixlore.dev>
References: <36044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36044#issuecomment-369319943
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36044&attempt_id=0311fd90-16c7-4af0-ab6f-8ce9309e5b77)

Partial log (click to expand)
```
shrinking /nix/store/b5rgri1akmfyznkwjixh3rf9gsvlijl9-sysstat-11.7.2/bin/sar
shrinking /nix/store/b5rgri1akmfyznkwjixh3rf9gsvlijl9-sysstat-11.7.2/lib/sa/sadc
gzipping man pages under /nix/store/b5rgri1akmfyznkwjixh3rf9gsvlijl9-sysstat-11.7.2/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/b5rgri1akmfyznkwjixh3rf9gsvlijl9-sysstat-11.7.2/lib  /nix/store/b5rgri1akmfyznkwjixh3rf9gsvlijl9-sysstat-11.7.2/bin
patching script interpreter paths in /nix/store/b5rgri1akmfyznkwjixh3rf9gsvlijl9-sysstat-11.7.2
/nix/store/b5rgri1akmfyznkwjixh3rf9gsvlijl9-sysstat-11.7.2/lib/sa/sa2: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/b5rgri1akmfyznkwjixh3rf9gsvlijl9-sysstat-11.7.2/lib/sa/sa1: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/b5rgri1akmfyznkwjixh3rf9gsvlijl9-sysstat-11.7.2...
/nix/store/b5rgri1akmfyznkwjixh3rf9gsvlijl9-sysstat-11.7.2
```
