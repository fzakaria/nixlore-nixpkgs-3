From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: update to fix nspawn containers
Date: Mon, 24 Sep 2018 09:59:39 +0000
Message-ID: <47264.c423926358@nixpkgs.nixlore.dev>
In-Reply-To: <47264@nixpkgs.nixlore.dev>
References: <47264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47264#issuecomment-423926358
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47264&attempt_id=ed2c3a04-ba19-42a6-acca-c954cdb383b6)

Attempted: systemd

Partial log (click to expand)
```
cannot build derivation '/nix/store/scl9wfrv6f89zkjg7m8jvrs1c1q73c5b-libmicrohttpd-0.9.59.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/iv3xlpvca2phbcwgwqg9pshhyl7skb0r-meson-0.46.1.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/1xz5krim9gl3c8n66zfn9i7vq4nzrn80-python3.6-lxml-4.2.4.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/4im8z3fk2lgjvw73fayckwllipyrn56b-gnome-doc-utils-0.20.10.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/b56l8jb1anda7hx7j4x2vrha1mghgp2b-python3-3.6.6-env.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/5zk5lm09rj60xkgzmks5d0dcv48xyb3m-shadow-4.6.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/mxvr07p2k28s0majxsv0hn78zppp9v46-util-linux-2.32.1.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/sl9m7s6fsb3j7hr0hd61b35x2a61rpha-glib-2.56.0.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/6nwhwdg4q07m8ds4y85a54sxpw2dfnff-systemd-239.drv': 43 dependencies couldn't be built
error: build of '/nix/store/6nwhwdg4q07m8ds4y85a54sxpw2dfnff-systemd-239.drv' failed
```
