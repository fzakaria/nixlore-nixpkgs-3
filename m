From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libuv: 1.20.3 -> 1.21.0
Date: Wed, 04 Jul 2018 13:25:08 +0000
Message-ID: <42986.c402478505@nixpkgs.nixlore.dev>
In-Reply-To: <42986@nixpkgs.nixlore.dev>
References: <42986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42986#issuecomment-402478505
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42986&attempt_id=b9799c20-545e-4703-844d-669a4e076b3c)

Attempted: libuv

Partial log (click to expand)
```
cannot build derivation '/nix/store/fnlk8l5dm5i8v99ahnwna1kvxlvylz74-apple-framework-Accelerate.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/3bckg731r2gp9spli25cxy7gvdvzbzmg-apple-framework-ServiceManagement.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/639al44amqbnh8i3pa62q349kryrpl5w-apple-framework-SystemConfiguration.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/7sm5qq854fkixavpmshk8aaslpsphlz1-apple-framework-CoreGraphics.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/6sjqw5qbcvmdrpxy8rnwjql2s1hns0zh-apple-framework-CoreServices.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/6p3kqar23m7dpp9r2z7ciz7aaamnxn49-apple-framework-CoreText.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/18hwcq7bwy7k8qshmdr53gy5d7f66d8l-apple-framework-ImageIO.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/k4nqzifp5x60n8jscx81vn3w0ggj1a0d-apple-framework-ApplicationServices.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/b3k3skc05sqka39cymqr7djb6rrqg53c-libuv-1.21.0.drv': 8 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/b3k3skc05sqka39cymqr7djb6rrqg53c-libuv-1.21.0.drv' failed
```
