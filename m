From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] http-parser: 2.8.0 -> 2.8.1
Date: Sun, 08 Apr 2018 13:49:42 +0000
Message-ID: <38348.c379552092@nixpkgs.nixlore.dev>
In-Reply-To: <38348@nixpkgs.nixlore.dev>
References: <38348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38348#issuecomment-379552092
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38348&attempt_id=3d6e4e11-bbd0-45b4-9c30-b6e676748a7a)

Attempted: nodejs

Partial log (click to expand)
```
cannot build derivation '/nix/store/pvm7hic00qnqylwl0w9hfaqj1q9c0pkk-apple-framework-ServiceManagement.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/qlm355ykkyvngihy254ydl5m14pwlk7b-apple-framework-SystemConfiguration.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/bdflqz9ryfx4rjvxiqagm9nrizj0q783-apple-framework-CoreGraphics.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/rrh3cclgpaxhjq5wsypvgp85b82r6zsk-apple-framework-CoreServices.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/pw9f9kns2l2m8rbdx9ai0d5rh07w19az-apple-framework-CoreText.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/6ila4pinz6imdy6mj46s3mpjdsfmgff9-apple-framework-ImageIO.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/idjcrrzis9yzsqjf8lcd10s7zd0aakhx-apple-framework-ApplicationServices.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/2m1zb0dh2vj1wyk8hzk3qnz6jxv52p85-libuv-1.19.2.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/lfhkw1jcjakd3xyshvma6wrdqr1mya18-nodejs-6.14.1.drv': 11 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/lfhkw1jcjakd3xyshvma6wrdqr1mya18-nodejs-6.14.1.drv' failed
```
