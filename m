From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pdf-quench: init at 1.0.5
Date: Mon, 30 Apr 2018 15:27:03 +0000
Message-ID: <39379.c385433761@nixpkgs.nixlore.dev>
In-Reply-To: <39379@nixpkgs.nixlore.dev>
References: <39379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39379#issuecomment-385433761
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39379&attempt_id=7942e97c-ffe3-4fbd-b6d3-95c98bb4550c)

Attempted: pdf-quench

Partial log (click to expand)
```
post-installation fixup
Wrapping program /nix/store/spcyv617x4xsaih7d43w1sg9wkc3hd3h-pdf-quench-1.0.5/bin/pdf-quench
shrinking RPATHs of ELF executables and libraries in /nix/store/spcyv617x4xsaih7d43w1sg9wkc3hd3h-pdf-quench-1.0.5
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/spcyv617x4xsaih7d43w1sg9wkc3hd3h-pdf-quench-1.0.5/bin
patching script interpreter paths in /nix/store/spcyv617x4xsaih7d43w1sg9wkc3hd3h-pdf-quench-1.0.5
/nix/store/spcyv617x4xsaih7d43w1sg9wkc3hd3h-pdf-quench-1.0.5/bin/.pdf-quench-wrapped: interpreter directive changed from " /usr/bin/python" to "/nix/store/ydxpyrgfqj6z7lqnv059566l7kpn35j3-python-2.7.14/bin/python"
checking for references to /build in /nix/store/spcyv617x4xsaih7d43w1sg9wkc3hd3h-pdf-quench-1.0.5...
wrapping `/nix/store/spcyv617x4xsaih7d43w1sg9wkc3hd3h-pdf-quench-1.0.5/bin/.pdf-quench-wrapped'...
/nix/store/spcyv617x4xsaih7d43w1sg9wkc3hd3h-pdf-quench-1.0.5
```
