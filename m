From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano: 2.9.4 -> 2.9.6
Date: Mon, 30 Apr 2018 19:16:56 +0000
Message-ID: <39744.c385500425@nixpkgs.nixlore.dev>
In-Reply-To: <39744@nixpkgs.nixlore.dev>
References: <39744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39744#issuecomment-385500425
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39744&attempt_id=91e675dc-eede-4c25-a7ef-648f3869060d)

Attempted: nano

Partial log (click to expand)
```
shrinking /nix/store/wcqa52ynjjbwacwdr5h1pnhqc89yv3k5-nano-2.9.6/bin/nano
gzipping man pages under /nix/store/wcqa52ynjjbwacwdr5h1pnhqc89yv3k5-nano-2.9.6/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wcqa52ynjjbwacwdr5h1pnhqc89yv3k5-nano-2.9.6/bin
patching script interpreter paths in /nix/store/wcqa52ynjjbwacwdr5h1pnhqc89yv3k5-nano-2.9.6
checking for references to /build in /nix/store/wcqa52ynjjbwacwdr5h1pnhqc89yv3k5-nano-2.9.6...
shrinking RPATHs of ELF executables and libraries in /nix/store/b8y1x75n1ly597qby70ckhwrr74m8km6-nano-2.9.6-info
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/b8y1x75n1ly597qby70ckhwrr74m8km6-nano-2.9.6-info
checking for references to /build in /nix/store/b8y1x75n1ly597qby70ckhwrr74m8km6-nano-2.9.6-info...
```
