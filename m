From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] racket: on darwin, use libiconv
Date: Fri, 16 Nov 2018 13:43:04 +0000
Message-ID: <35429.c439396496@nixpkgs.nixlore.dev>
In-Reply-To: <35429@nixpkgs.nixlore.dev>
References: <35429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35429#issuecomment-439396496
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35429&attempt_id=505c0291-b538-4abc-927b-ddd47bf3886b)

Attempted: racket, racket-minimal

Partial log (click to expand)
```
copying path '/nix/store/jnn7kk6rsrpwr8ks80f60d4pkm38crm1-libmicrohttpd-0.9.59' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/haf7c8iah82an4r044sbxvlq83yy9ffh-systemd-239' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/n0lb5g87hd7xaa09pinaf74r4p9ckgsi-dbus-1.12.10' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/xzgmxp8ry1kwbpq8sgm4srg9jmmfb44m-at-spi2-core-2.28.0' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/jglz63ny49xcjjkd9240di4p0z05mspc-at-spi2-atk-2.26.2' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/p4b0avnpcvvj6b108zba9j61fgir5b2k-gtk+3-3.22.30' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/9q8vl7kzmckcrvn5nmirp6s13ysznrxl-racket-7.1' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/ymb05vac1gvbiwd1g5dhdicwngr5bhw1-racket-minimal-7.1' from 'https://nix-cache.s3.amazonaws.com'...
/nix/store/9q8vl7kzmckcrvn5nmirp6s13ysznrxl-racket-7.1
/nix/store/ymb05vac1gvbiwd1g5dhdicwngr5bhw1-racket-minimal-7.1
```
