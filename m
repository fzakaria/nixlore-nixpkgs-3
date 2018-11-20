From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add check phase to ninja setup hook
Date: Tue, 20 Nov 2018 21:42:27 +0000
Message-ID: <50527.c440439669@nixpkgs.nixlore.dev>
In-Reply-To: <50527@nixpkgs.nixlore.dev>
References: <50527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50527#issuecomment-440439669
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50527&attempt_id=bcfaa02a-87b8-4e46-9441-501a7890b304)

Attempted: cmark, at-spi2-atk

Partial log (click to expand)
```
cannot build derivation '/nix/store/dfqabdp28vlv7a17f3j51pdscfhkgchn-apple-framework-Foundation.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/wkrk521h2swd0xabcsgg96ha910pgwwd-apple-framework-QuartzCore.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/bkccj6ahzwyqpfwzv1b9665y6chhsy13-apple-framework-Carbon.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/d06pxzq36jpqxy8cz135yrl0zazjyvm0-cairo-1.16.0.drv': 17 dependencies couldn't be built
cannot build derivation '/nix/store/jgp3g91gnd149vl8a83bd0lfi6v0gwn5-absolute_gir_path.patch.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/8v4v4vhsrp30cw6hswa3kgsj9j7fivf8-gobject-introspection-1.56.0.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/zp1443h950s80adljz684353zgqm5nws-at-spi2-core-2.28.0.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/cihh91mmcnb8hlyq9qhj53q78hci1mch-atk-2.28.1.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/ahlhx5hiyvhlpq3va13d6g3d5bzf0ba3-at-spi2-atk-2.26.2.drv': 10 dependencies couldn't be built
error: build of '/nix/store/ahlhx5hiyvhlpq3va13d6g3d5bzf0ba3-at-spi2-atk-2.26.2.drv', '/nix/store/kvypd8kny63v0b4z6qjhx19s8k7gqw6m-cmark-0.28.3.drv' failed
```
