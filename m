From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add check phase to ninja setup hook
Date: Mon, 19 Nov 2018 02:19:45 +0000
Message-ID: <50527.c439752338@nixpkgs.nixlore.dev>
In-Reply-To: <50527@nixpkgs.nixlore.dev>
References: <50527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50527#issuecomment-439752338
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50527&attempt_id=22e64294-fa36-4d47-a7b4-7063eea0ea51)

Attempted: glib, meson, ninja

Partial log (click to expand)
```
cannot build derivation '/nix/store/d6fsin2smra7g390z862fdvjbk63zw7q-libxml2-2.9.8.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/9c97hslvfkd9xz4iyh7drcnfvkajqz5k-libxslt-1.1.32.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/k0jid42z9m7jjfhfwzjl98hlyk3pxhks-ninja-1.8.2.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/5ag7hcglas7vs7495xx583zmpmcryl6q-swift-corefoundation.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/wxdqhk8ahxz24jv7fm10s4pmmld5c895-python3-3.7.1.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/asmk1fp8dj48mwjdrg9vm6z8rr2fg1y4-hook.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/xnf9fwibx1z6grjlp7vfydddn84wbl99-python3.7-bootstrapped-pip-18.1.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/8lvyw58l01saz97kjia06c8vfpi74sm2-python3.7-setuptools-40.4.3.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/hp988qnb31qxqvdi7s3lyx0jk931h3c3-meson-0.48.2.drv': 9 dependencies couldn't be built
error: build of '/nix/store/hp988qnb31qxqvdi7s3lyx0jk931h3c3-meson-0.48.2.drv', '/nix/store/k0jid42z9m7jjfhfwzjl98hlyk3pxhks-ninja-1.8.2.drv', '/nix/store/ycdsz5ld11qdmzdahalm13i4i485aynk-glib-2.56.0.drv' failed
```
