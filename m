From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: remove unused LDFLAGS in generic-builder
Date: Thu, 19 Jul 2018 20:23:35 +0000
Message-ID: <43825.c406402676@nixpkgs.nixlore.dev>
In-Reply-To: <43825@nixpkgs.nixlore.dev>
References: <43825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43825#issuecomment-406402676
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43825&attempt_id=12fbfdfc-d5ed-4ad1-80cd-0345809ba164)

Attempted: haskellPackages.aeson

Partial log (click to expand)
```
cannot build derivation '/nix/store/11c7ld4ky104pbic8cml42gzvnrmlws9-tasty-quickcheck-0.10.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/yhqzyz5w2zymvh37yx3f1ms7ydqy17d8-base-orphans-0.7.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/r7dqa6kxv4gh9j9zgkazmd8z5ipj4awd-generic-deriving-1.12.2.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/ahpp96yyjdfxdz2qslq2czn9nwm67jag-uuid-types-1.0.3.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/arzpmycwc4kba5idq880mfsnkrhlrry5-tasty-ant-xml-1.1.4.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/rv8xk8wl7vmx4c7y1mjypr7q3bawlhlc-scientific-0.3.6.2.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/yj689hd526j91xaz1xgf9d0414ylgfv8-attoparsec-0.13.2.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/rmz0jrdi10aknmdxw70h9bh88rlli6hk-quickcheck-instances-0.3.18.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/833as91vmwjv3gqya9invsvrni84ay2n-aeson-1.3.1.1.drv': 25 dependencies couldn't be built
error: build of '/nix/store/833as91vmwjv3gqya9invsvrni84ay2n-aeson-1.3.1.1.drv' failed
```
