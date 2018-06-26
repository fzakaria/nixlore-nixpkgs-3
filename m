From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Firefox 61
Date: Tue, 26 Jun 2018 23:34:21 +0000
Message-ID: <42631.c400495587@nixpkgs.nixlore.dev>
In-Reply-To: <42631@nixpkgs.nixlore.dev>
References: <42631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42631#issuecomment-400495587
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42631&attempt_id=436013a2-bd46-4ef3-be4a-76d80524b5e6)

Attempted: firefoxPackages.tor-browser

Partial log (click to expand)
```
warning: SQLite database '/nix/var/nix/db/db.sqlite' is busy
waiting for locks or build slots...
copying path '/nix/store/mbc6z3vjzaksr0b6h46jzpjrwbl285b6-libevent-2.1.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/g0fhflc875yf3vkjmw3fgjiw3xr5d506-dbus-glib-0.110-dev' from 'https://cache.nixos.org'...
acquiring/releasing lock: Resource deadlock avoided
copying path '/nix/store/lanji56xqpc73mkgz1jhsnp6mbvjp67d-libvpx-1.7.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/kxwc18m8k0ncja0pns0y8jca8qs2lj4w-cargo-bootstrap-1.26.1' from 'https://cache.nixos.org'...
waiting for locks or build slots...
cannot build derivation '/nix/store/ih7x1jhkz4jcyh2qd07hilgm4wxzzp1d-tor-browser-unwrapped-7.5.5.drv': 3 dependencies couldn't be built
error: build of '/nix/store/ih7x1jhkz4jcyh2qd07hilgm4wxzzp1d-tor-browser-unwrapped-7.5.5.drv' failed
```
