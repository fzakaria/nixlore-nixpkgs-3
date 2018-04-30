From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-cola: 3.0 -> 3.1
Date: Mon, 30 Apr 2018 23:22:34 +0000
Message-ID: <39769.c385557487@nixpkgs.nixlore.dev>
In-Reply-To: <39769@nixpkgs.nixlore.dev>
References: <39769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39769#issuecomment-385557487
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39769&attempt_id=b1d854f5-e2d0-41f3-93f9-6759b27f2bbf)

Attempted: git-cola

Partial log (click to expand)
```
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ws132w3x5vz27rahj6rgj0zmrlgna2jz-git-cola-3.1/lib  /nix/store/ws132w3x5vz27rahj6rgj0zmrlgna2jz-git-cola-3.1/bin
patching script interpreter paths in /nix/store/ws132w3x5vz27rahj6rgj0zmrlgna2jz-git-cola-3.1
/nix/store/ws132w3x5vz27rahj6rgj0zmrlgna2jz-git-cola-3.1/share/git-cola/bin/git-xbase: interpreter directive changed from "/usr/bin/env python" to "/nix/store/ydxpyrgfqj6z7lqnv059566l7kpn35j3-python-2.7.14/bin/python"
/nix/store/ws132w3x5vz27rahj6rgj0zmrlgna2jz-git-cola-3.1/share/git-cola/bin/ssh-askpass: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/ws132w3x5vz27rahj6rgj0zmrlgna2jz-git-cola-3.1/share/git-cola/bin/ssh-askpass-darwin: interpreter directive changed from " /bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/ws132w3x5vz27rahj6rgj0zmrlgna2jz-git-cola-3.1...
wrapping `/nix/store/ws132w3x5vz27rahj6rgj0zmrlgna2jz-git-cola-3.1/bin/git-cola'...
wrapping `/nix/store/ws132w3x5vz27rahj6rgj0zmrlgna2jz-git-cola-3.1/bin/git-dag'...
/nix/store/ws132w3x5vz27rahj6rgj0zmrlgna2jz-git-cola-3.1
```
