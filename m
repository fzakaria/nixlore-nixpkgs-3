From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bump: pythonPackages.simanneal, fastjet, herwig
Date: Thu, 22 Nov 2018 00:55:23 +0000
Message-ID: <49573.c440871731@nixpkgs.nixlore.dev>
In-Reply-To: <49573@nixpkgs.nixlore.dev>
References: <49573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49573#issuecomment-440871731
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49573&attempt_id=641f9d0a-b8ad-4906-873d-dc24015757fc)

Attempted: fastjet, herwig

Partial log (click to expand)
```
copying path '/nix/store/y5lm8ydw96hy1bzrgj97bh9yrs8k9q5w-texlive-bin-2018' from 'https://cache.nixos.org'...
copying path '/nix/store/hbm20pgc3kpy6lxsc2r36ggyx7n9l0in-texlive-core-big.bin-2018-luatex' from 'https://cache.nixos.org'...
copying path '/nix/store/iidhswrjadz7xfd1zciczkdwgyqgbn6k-texlive-core-big.bin-2018-metafont' from 'https://cache.nixos.org'...
copying path '/nix/store/pbrakxr3wlbq19q9z7qgib443z8svwzr-texlive-xdvi.bin-2018' from 'https://cache.nixos.org'...
copying path '/nix/store/ngi5p4zq4xa4hr9a0bf3v8kz2mxw4dxw-texlive-combined-2018' from 'https://cache.nixos.org'...
cannot link '/nix/store/.links/1zyw0yjzvmaaz5fydi16ybvwshd1nh0yv8q80gs0frix12gbibmk' to '/nix/store/ngi5p4zq4xa4hr9a0bf3v8kz2mxw4dxw-texlive-combined-2018/bin/psbook': No space left on device
cannot build derivation '/nix/store/jhhgbnrpnxv31lww89jv3c1v52klsd1r-rivet-2.6.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3gs0578fcr3jykiady5h1582xz0js8dc-thepeg-2.1.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/v3w08dzxyw64wxkwp3l7fx0syrn5n9rd-herwig-7.1.4.drv': 2 dependencies couldn't be built
error: build of '/nix/store/v3w08dzxyw64wxkwp3l7fx0syrn5n9rd-herwig-7.1.4.drv', '/nix/store/xn5fi4cy631kn0yc3wcqzf21vk698nin-fastjet-3.3.2.drv' failed
```
