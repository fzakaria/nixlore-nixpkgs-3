From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Net-SSLeay fails to cross compile
Date: Sat, 29 Oct 2022 22:43:09 +0000
Message-ID: <53021.c1296007513@nixpkgs.nixlore.dev>
In-Reply-To: <53021@nixpkgs.nixlore.dev>
References: <53021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53021#issuecomment-1296007513
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is working now. With nixpkgs at 9ecc270f02b09b2f6a76b98488554dd842797357:

```
nix build 'nixpkgs#pkgsCross.armv7l-hf-multiplatform.perlPackages.NetSSLeay'
```
