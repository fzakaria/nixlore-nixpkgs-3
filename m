From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elixir: 1.7.0 -> 1.7.2
Date: Mon, 06 Aug 2018 07:04:24 +0000
Message-ID: <44534.c410608874@nixpkgs.nixlore.dev>
In-Reply-To: <44534@nixpkgs.nixlore.dev>
References: <44534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44534#issuecomment-410608874
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44534&attempt_id=52504c3c-eb3a-4442-bdf2-d130e84652ef)

Attempted: elixir

Partial log (click to expand)
```
cannot build derivation '/nix/store/nkqjgrc1n006y6kba5d0xspc0r0cwxqy-gtk-doc-1.28.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jwvnbpfgyhkkdmrvx1bhnsm870v55hxq-gdk-pixbuf-2.36.12.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/gfkx402mx4slqihg6aj6fddpm223vn4s-gtk+-2.24.32.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/m1max5j44w5lx1hmrqwyypkig7wacqnf-polkit-0.113.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/5mrgp317wp5jxhxy6ghfdzbvvv7jlyms-gconf-3.2.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0w3xmmzzszxfrdk1fjvrx9b16qbhmg8y-wxwidgets-3.0.3.1.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/17gar7134qcl6kvsfk9iqzcbm80hxhf7-erlang-19.3.6.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/hiwag40mzb9r76p07pyb3vhzwlnxhy86-rebar-2.5.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7a15whk5s5xln74biqk4551lpmal0sb4-elixir-1.6.5.drv': 2 dependencies couldn't be built
error: build of '/nix/store/7a15whk5s5xln74biqk4551lpmal0sb4-elixir-1.6.5.drv' failed
```
