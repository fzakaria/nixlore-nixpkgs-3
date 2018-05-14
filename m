From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccnet: 6.1.7 -> 6.1.8
Date: Mon, 14 May 2018 12:39:04 +0000
Message-ID: <40495.c388802031@nixpkgs.nixlore.dev>
In-Reply-To: <40495@nixpkgs.nixlore.dev>
References: <40495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40495#issuecomment-388802031
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40495&attempt_id=b5052a0e-1ee1-45af-a178-c412856cf4b5)

Attempted: ccnet

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/m6kb0q6wzq4sdsr09m3b1wnr73wnsx76-ccnet-6.1.8
shrinking /nix/store/m6kb0q6wzq4sdsr09m3b1wnr73wnsx76-ccnet-6.1.8/bin/ccnet-init
shrinking /nix/store/m6kb0q6wzq4sdsr09m3b1wnr73wnsx76-ccnet-6.1.8/bin/ccnet
shrinking /nix/store/m6kb0q6wzq4sdsr09m3b1wnr73wnsx76-ccnet-6.1.8/lib/libccnet.so.0.0.0
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m6kb0q6wzq4sdsr09m3b1wnr73wnsx76-ccnet-6.1.8/lib  /nix/store/m6kb0q6wzq4sdsr09m3b1wnr73wnsx76-ccnet-6.1.8/bin
patching script interpreter paths in /nix/store/m6kb0q6wzq4sdsr09m3b1wnr73wnsx76-ccnet-6.1.8
checking for references to /build in /nix/store/m6kb0q6wzq4sdsr09m3b1wnr73wnsx76-ccnet-6.1.8...
/nix/store/m6kb0q6wzq4sdsr09m3b1wnr73wnsx76-ccnet-6.1.8
```
