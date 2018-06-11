From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequeler: 0.5.4 -> 0.5.5
Date: Mon, 11 Jun 2018 01:58:40 +0000
Message-ID: <41785.c396102469@nixpkgs.nixlore.dev>
In-Reply-To: <41785@nixpkgs.nixlore.dev>
References: <41785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41785#issuecomment-396102469
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41785&attempt_id=7a938312-0fce-4893-a5ec-e7a8a9e4f13d)

Attempted: sequeler

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2mgj3fsz7xiq05zkhp6isjzb4mnl2qdh-granite-0.5
shrinking /nix/store/2mgj3fsz7xiq05zkhp6isjzb4mnl2qdh-granite-0.5/bin/granite-demo
shrinking /nix/store/2mgj3fsz7xiq05zkhp6isjzb4mnl2qdh-granite-0.5/lib/libgranite.so.4.0
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2mgj3fsz7xiq05zkhp6isjzb4mnl2qdh-granite-0.5/lib  /nix/store/2mgj3fsz7xiq05zkhp6isjzb4mnl2qdh-granite-0.5/bin
patching script interpreter paths in /nix/store/2mgj3fsz7xiq05zkhp6isjzb4mnl2qdh-granite-0.5
checking for references to /build in /nix/store/2mgj3fsz7xiq05zkhp6isjzb4mnl2qdh-granite-0.5...
cannot build derivation '/nix/store/0l9sqrqr672m5iaprdnkxl1p4wn2xnlg-sequeler-0.5.5.drv': 1 dependencies couldn't be built
error: build of '/nix/store/0l9sqrqr672m5iaprdnkxl1p4wn2xnlg-sequeler-0.5.5.drv' failed
```
