From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] translate-shell: 0.9.6.6 -> 0.9.6.7
Date: Wed, 21 Mar 2018 11:10:04 +0000
Message-ID: <37549.c374902679@nixpkgs.nixlore.dev>
In-Reply-To: <37549@nixpkgs.nixlore.dev>
References: <37549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37549#issuecomment-374902679
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37549&attempt_id=38d05b4c-185a-4070-950d-1b73250599ae)

Attempted: translate-shell

Partial log (click to expand)
```
cannot build derivation '/nix/store/0ndcfc535wn8a154dnal9b44i27x01ng-tls-1.4.1.drv': 18 dependencies couldn't be built
cannot build derivation '/nix/store/29vw3hphbbq9xi5k4b50a65ph31c800l-connection-0.2.8.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/nr9wr5n8a8fpz0x3gmfdfp4jjzqidfxg-foldl-1.3.7.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/pgk8713826v0myn6p7rwvyd4ldjmr8w4-http-client-tls-0.3.5.3.drv': 14 dependencies couldn't be built
cannot build derivation '/nix/store/1l35z7mx2v0187yvpsbifdwmm0ymr89i-mono-traversable-1.0.8.1.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/zf27sni4cbfsjlkbllavka9yyd4hhqig-conduit-1.3.0.1.drv': 16 dependencies couldn't be built
cannot build derivation '/nix/store/lxk5qch835cwm3gra05wx6alwlqvxqd9-yaml-0.8.28.drv': 16 dependencies couldn't be built
cannot build derivation '/nix/store/h47xmaa0dianm6wdhy9dpq43zv1vnz0c-pandoc-2.1.2.drv': 43 dependencies couldn't be built
cannot build derivation '/nix/store/90kri52x060bmrvdgr30andjrh8fcc62-translate-shell-0.9.6.7.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/90kri52x060bmrvdgr30andjrh8fcc62-translate-shell-0.9.6.7.drv' failed
```
