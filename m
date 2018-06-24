From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Even more android fixes
Date: Sun, 24 Jun 2018 21:09:49 +0000
Message-ID: <42412.c399787867@nixpkgs.nixlore.dev>
In-Reply-To: <42412@nixpkgs.nixlore.dev>
References: <42412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42412#issuecomment-399787867
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42412&attempt_id=347e889b-741b-40ff-8559-4e764373bc54)

Attempted: ghc, libiconv

Partial log (click to expand)
```
these paths will be fetched (100.89 MiB download, 1306.19 MiB unpacked):
  /nix/store/i2d6l6w99qlwhz6gbz4hxl4d9238drfj-ghc-8.2.2
  /nix/store/yzphq2ly3r11jwai4ya7snnl6p1vd7kd-ghc-8.2.2-doc
copying path '/nix/store/yzphq2ly3r11jwai4ya7snnl6p1vd7kd-ghc-8.2.2-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/i2d6l6w99qlwhz6gbz4hxl4d9238drfj-ghc-8.2.2' from 'https://cache.nixos.org'...
/nix/store/i2d6l6w99qlwhz6gbz4hxl4d9238drfj-ghc-8.2.2
/nix/store/nbiacn62k38saz9mb108b13gp9zcmrzc-glibc-iconv-2.27
```
