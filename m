From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meson: 0.46.1 -> 0.47.0
Date: Fri, 13 Jul 2018 15:32:50 +0000
Message-ID: <42994.c404868762@nixpkgs.nixlore.dev>
In-Reply-To: <42994@nixpkgs.nixlore.dev>
References: <42994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42994#issuecomment-404868762
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42994&attempt_id=1a182247-9cb5-471f-beb7-c8aeb388d08b)

Attempted: json-glib

The following builds were skipped because they don't evaluate on x86_64-darwin: systemd

Partial log (click to expand)
```
cannot build derivation '/nix/store/9mxx2xb10gd9nl0gscpwqcf660734k1w-apple-framework-ApplicationServices.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/jpi6cg1yx34n5d9bi0j2cwhjf53aawch-apple-framework-CoreVideo.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/by14bd44mcnlzs1dqm6mzyvdy2c4a639-apple-framework-Foundation.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/0zxmrwg66zv6vzn7dk8ai6ynkq13zdc9-apple-framework-QuartzCore.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/slsv6a3xpgynsyjp88iddj6kn9i4mb9v-apple-framework-Carbon.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/v4idfv0kyf5dccsvxsnsl3z81cfi126d-cairo-1.15.12.drv': 20 dependencies couldn't be built
cannot build derivation '/nix/store/13yiwljh479p078wwm3j2hdx100bc09j-absolute_gir_path.patch.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/10bcvjs35ykb4ax38ifikrkfb7lzjdna-gobject-introspection-1.56.0.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/bfjwlnj4nlkh51mdbvkj3krq7nw1yzlf-json-glib-1.4.2.drv': 9 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/bfjwlnj4nlkh51mdbvkj3krq7nw1yzlf-json-glib-1.4.2.drv' failed
```
