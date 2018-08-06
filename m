From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elixir: 1.7.0 -> 1.7.2
Date: Mon, 06 Aug 2018 17:33:47 +0000
Message-ID: <44534.c410788187@nixpkgs.nixlore.dev>
In-Reply-To: <44534@nixpkgs.nixlore.dev>
References: <44534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44534#issuecomment-410788187
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44534&attempt_id=1358e284-b1f2-4346-b691-86bb40ab76e7)

Attempted: beam.packages.erlang.elixir_1_7

Partial log (click to expand)
```
cannot build derivation '/nix/store/nkqjgrc1n006y6kba5d0xspc0r0cwxqy-gtk-doc-1.28.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jwvnbpfgyhkkdmrvx1bhnsm870v55hxq-gdk-pixbuf-2.36.12.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/m1max5j44w5lx1hmrqwyypkig7wacqnf-polkit-0.113.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/5mrgp317wp5jxhxy6ghfdzbvvv7jlyms-gconf-3.2.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gfkx402mx4slqihg6aj6fddpm223vn4s-gtk+-2.24.32.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/0w3xmmzzszxfrdk1fjvrx9b16qbhmg8y-wxwidgets-3.0.3.1.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/17gar7134qcl6kvsfk9iqzcbm80hxhf7-erlang-19.3.6.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/hiwag40mzb9r76p07pyb3vhzwlnxhy86-rebar-2.5.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/65wbvj2284j1y09z23x7wr9n7m2qcyq7-elixir-1.7.2.drv': 2 dependencies couldn't be built
error: build of '/nix/store/65wbvj2284j1y09z23x7wr9n7m2qcyq7-elixir-1.7.2.drv' failed
```
