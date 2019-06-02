From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: init at 2019-05-03
Date: Sun, 02 Jun 2019 14:30:35 +0000
Message-ID: <58312.c498036369@nixpkgs.nixlore.dev>
In-Reply-To: <58312@nixpkgs.nixlore.dev>
References: <58312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58312#issuecomment-498036369
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Odd... this failed to build for me locally:
```
hash mismatch in fixed-output derivation '/nix/store/b4nyzs0iy8xk2h730c8zmy35c475x4cz-source':
  wanted: sha256:0lvw1i3601ycc6ipnssq398hcgsaq2an91wic46ppd5qqlck50fi
  got:    sha256:1906ndyrpyd6jwklbw0s839glv4fp693qxb2sxsjdnimmxgd0l1k
cannot build derivation '/nix/store/8zvby1nfd477j2gifdq92mwp6ry9w4n3-yuzu-unstable-2019-05-03.drv': 1 dependencies couldn't be built
error: build of '/nix/store/8zvby1nfd477j2gifdq92mwp6ry9w4n3-yuzu-unstable-2019-05-03.drv' failed
```
