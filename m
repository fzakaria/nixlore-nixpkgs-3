From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] configuration-ghc-8.4.x: bump to dhall_1_14_0
Date: Sun, 03 Jun 2018 10:18:52 +0000
Message-ID: <41334.c394151908@nixpkgs.nixlore.dev>
In-Reply-To: <41334@nixpkgs.nixlore.dev>
References: <41334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41334#issuecomment-394151908
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41334&attempt_id=be68ef0c-c091-463b-9870-ee66a5783c52)

Attempted: haskell.packages.ghc843.dhall

Partial log (click to expand)
```
cannot build derivation '/nix/store/3x7saf4khiagza1akx5jga7qwy8krf4m-x509-system-1.6.6.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/l6mxpfjc98d07zc9lgaddyfaygxkvn53-x509-validation-1.6.10.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/81x2w4bn8vk7qq0s0pii4zv15q7xbwph-kan-extensions-5.1.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/s23hrwa6w9skpmiv8i1q6ixin7is76bw-tls-1.4.1.drv': 17 dependencies couldn't be built
cannot build derivation '/nix/store/yy1f3qdamc8yipnczxzih2zvazn1y9az-connection-0.2.8.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/ld0bgxmaaq2f7c535d68wacw9nap44m6-lens-4.16.1.drv': 34 dependencies couldn't be built
cannot build derivation '/nix/store/nsriqbv9yvj7zqzrf8v9cvqgj6xs1xbh-http-client-tls-0.3.5.3.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/j70k0yyslrdijbr7q4gw4cp1nbqm4gs6-insert-ordered-containers-0.2.1.0.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/8n1lmv9f86sl63sihdfywq7673j6w3fv-dhall-1.14.0.drv': 25 dependencies couldn't be built
error: build of '/nix/store/8n1lmv9f86sl63sihdfywq7673j6w3fv-dhall-1.14.0.drv' failed
```
