From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: gpsbabel: Fix build with qt59
Date: Mon, 12 Feb 2018 22:26:34 +0000
Message-ID: <33836.c365084345@nixpkgs.nixlore.dev>
In-Reply-To: <33836@nixpkgs.nixlore.dev>
References: <33836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33836#issuecomment-365084345
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33836&attempt_id=4bcaaacd-54d2-4202-8967-77e03213f1b9)

Partial log (click to expand)
```
Running ./testo.d/wintec_tes.test
Running ./testo.d/xcsv.test
Running ./testo.d/xmap.test
Running ./testo.d/xmapwpt.test
Running ./testo.d/xol.test
Running UTF-8 BOM test
Running well-formed XML test
make: *** [Makefile:190: check] Error 15
builder for ‘/nix/store/qy85vg1zsh4fdn4bhshjmbima50kpdm5-gpsbabel-1.5.4.drv’ failed with exit code 2
error: build of ‘/nix/store/qy85vg1zsh4fdn4bhshjmbima50kpdm5-gpsbabel-1.5.4.drv’ failed
```
