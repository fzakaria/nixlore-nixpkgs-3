From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paper-icon-theme: 2017-11-20 -> 2018-06-24
Date: Thu, 12 Jul 2018 21:02:53 +0000
Message-ID: <43419.c404649852@nixpkgs.nixlore.dev>
In-Reply-To: <43419@nixpkgs.nixlore.dev>
References: <43419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43419#issuecomment-404649852
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43419&attempt_id=c59b161a-1d5f-4467-aa12-8132de7afa71)

Attempted: paper-icon-theme

Partial log (click to expand)
```

trying https://github.com/snwh/paper-icon-theme/archive/c7cd013fba06dd8fd5cdff9f885520e2923266b8.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   163    0   163    0     0    317      0 --:--:-- --:--:-- --:--:--   317
100 46.2M    0 46.2M    0     0  8182k      0 --:--:--  0:00:05 --:--:-- 10.5M
unpacking source archive /private/tmp/nix-build-source.drv-0/c7cd013fba06dd8fd5cdff9f885520e2923266b8.tar.gz
fixed-output derivation produced path '/nix/store/cz1kl9x1zad2fv7ickv4aksym5f4driz-source' with sha256 hash '01x6pds9gcy377p8gjlc5ps2bc4wygd74fnpnmz4h6wmwfr8g2yz' instead of the expected hash '0x45zkjnmbz904df63ph06npbm3phpgck4xwyymx8r8jgrfplk6v'
cannot build derivation '/nix/store/768pi5a812qxfw87i3sc2az9x65bv143-paper-icon-theme-2018-06-24.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/768pi5a812qxfw87i3sc2az9x65bv143-paper-icon-theme-2018-06-24.drv' failed
```
