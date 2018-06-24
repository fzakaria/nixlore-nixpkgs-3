From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lollypop: 0.9.514 -> 0.9.516
Date: Sun, 24 Jun 2018 18:24:14 +0000
Message-ID: <42451.c399776750@nixpkgs.nixlore.dev>
In-Reply-To: <42451@nixpkgs.nixlore.dev>
References: <42451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42451#issuecomment-399776750
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42451&attempt_id=c118a596-e1e4-4c6d-81f8-43a06b2f9c8e)

Attempted: lollypop

Partial log (click to expand)
```
Receiving objects: 100% (204/204), 399.49 KiB | 760.00 KiB/s, done.
Resolving deltas: 100% (52/52), done.
From https://gitlab.gnome.org/World/lollypop
 * tag               0.9.515    -> FETCH_HEAD
Switched to a new branch 'fetchgit'
Submodule 'subprojects/po' (https://gitlab.gnome.org/gnumdk/lollypop-po) registered for path 'subprojects/po'
error: key does not contain a section: .url
builder for '/nix/store/pwvwhaf9747j0dqv5fq8c5zr7qh4svyy-lollypop.drv' failed with exit code 1
cannot build derivation '/nix/store/3n2bmxjmcbi2c65na0bsskj8q6gnp1b0-lollypop-0.9.515.drv': 1 dependencies couldn't be built
error: build of '/nix/store/3n2bmxjmcbi2c65na0bsskj8q6gnp1b0-lollypop-0.9.515.drv' failed
```
