From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gettext: 0.19.8 -> 0.19.8.1
Date: Fri, 09 Mar 2018 18:18:52 +0000
Message-ID: <36530.c371900050@nixpkgs.nixlore.dev>
In-Reply-To: <36530@nixpkgs.nixlore.dev>
References: <36530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36530#issuecomment-371900050
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36530&attempt_id=fb9fe4bf-50cc-493a-904e-32f4ffeaf44f)

Partial log (click to expand)
```
cannot build derivation '/nix/store/gwsblgg6k4qzvfag3f6zfarshzjk5jyp-ICU-osx-10.10.5.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/imdqdsrykd0f6r6xvlinyc511g7c71w8-cctools-binutils-darwin.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/v3k7idj3i93kffgmdii9za323vxcq6ag-gnutar-1.30.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/31wng21244jivazfk4xw224315gd2zf2-CF-osx-10.10.5.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/9x2h56jy4aixqykmrqih03n2nj5q9jcb-cctools-binutils-darwin-wrapper.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/pgyrdj585c7fkrgc9ark18h41xjj07g3-clang-wrapper-5.0.1.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/1mxhqrj5acax5kgbal0fgszbdy6frd5q-stdenv-darwin.drv': 35 dependencies couldn't be built
cannot build derivation '/nix/store/h7sixc6kinvqxlsfsf5230m4yyk5mp9n-libiconv-osx-10.11.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/kafg1qysq8lxi42hsp142iz2hiv7z8xj-gettext-0.19.8.1.drv': 4 dependencies couldn't be built
error: build of '/nix/store/kafg1qysq8lxi42hsp142iz2hiv7z8xj-gettext-0.19.8.1.drv' failed
```
