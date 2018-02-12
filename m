From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: gpsbabel: Fix build with qt59
Date: Mon, 12 Feb 2018 21:35:43 +0000
Message-ID: <33836.c365070070@nixpkgs.nixlore.dev>
In-Reply-To: <33836@nixpkgs.nixlore.dev>
References: <33836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33836#issuecomment-365070070
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33836&attempt_id=2600b208-e63d-4ab0-8f2e-00169d364379)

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
builder for '/nix/store/xg7yikhg7c2snzzkbz0jxjq00pzmsp49-gpsbabel-1.5.4.drv' failed with exit code 2
error: build of '/nix/store/xg7yikhg7c2snzzkbz0jxjq00pzmsp49-gpsbabel-1.5.4.drv' failed
```
