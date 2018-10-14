From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd_clientlib: 2.15 -> 2.16
Date: Sun, 14 Oct 2018 16:18:19 +0000
Message-ID: <48412.c429639695@nixpkgs.nixlore.dev>
In-Reply-To: <48412@nixpkgs.nixlore.dev>
References: <48412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48412#issuecomment-429639695
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48412&attempt_id=60e5a42c-5e0b-470d-9d50-cc5b3cfc6269)

Attempted: ario, mpc_cli, mpd, mpdcron, mpdscribble, ncmpc, ncmpcpp, vimpc, ympd

Partial log (click to expand)
```
cannot build derivation '/nix/store/hzd5ni4mv0b4n8mpdxzy0k42z86jhx1a-x509-system-1.6.6.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/267vazdwyiwhz2q0pjdkq15cgip1clv3-x509-validation-1.6.10.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/1h66bm6vfhq7mvlfnp6hsfyc6fvfsyg7-conduit-1.3.0.3.drv': 14 dependencies couldn't be built
cannot build derivation '/nix/store/3fzzc1yibapgii2rp1cng0hx8sqpaam7-tls-1.4.1.drv': 17 dependencies couldn't be built
cannot build derivation '/nix/store/4pshqfj6anprvczyv4h1msixix7nxfqi-connection-0.2.8.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/8sqq7i07yzblk23ggvk243vwvf4wkryd-yaml-0.8.32.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/5r1yhbqdkmknp0hhj1xkm6yc8lr4jy94-http-client-tls-0.3.5.3.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/1fyjhlv0fqacl4a4l04y90c4k6kxi5g9-pandoc-2.2.1.drv': 40 dependencies couldn't be built
cannot build derivation '/nix/store/21bsn02j5gxs243vjcp3h6nbcxsrha47-mpdcron-20130809.drv': 1 dependencies couldn't be built
error: build of '/nix/store/21bsn02j5gxs243vjcp3h6nbcxsrha47-mpdcron-20130809.drv' failed
```
