From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd: 1.1.2 -> 1.2.1
Date: Wed, 21 Nov 2018 21:37:20 +0000
Message-ID: <48519.c440817845@nixpkgs.nixlore.dev>
In-Reply-To: <48519@nixpkgs.nixlore.dev>
References: <48519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48519#issuecomment-440817845
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48519&attempt_id=17f839c4-a993-4a67-92c5-e984cb6b0c42)

Attempted: fwupd

Partial log (click to expand)
```

meson.build:1:0: ERROR:  Meson version is 0.46.1 but project requires >=0.47.0.

A full log can be found at /build/source/build/meson-logs/meson-log.txt
builder for '/nix/store/35mqrbxnlah72s9jn7h8i7sgl1insn3f-libxmlb-0.1.4.drv' failed with exit code 1
copying path '/nix/store/3c5yqwrirqr0vijz88bji9iz0lpph5r7-glib-networking-2.56.0' from 'https://cache.nixos.org'...
copying path '/nix/store/w995pgjd7pn498x9vx3rb0z08261nhad-libproxy-0.4.15-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/s9av84m8jdvfv73d3xszx5riza52a9d3-glib-networking-2.56.0-dev' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/bjck5v5aw5d1mc7w4hz7psxz52lnqgsg-fwupd-1.2.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/bjck5v5aw5d1mc7w4hz7psxz52lnqgsg-fwupd-1.2.0.drv' failed
```
