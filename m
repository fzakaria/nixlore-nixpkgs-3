From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tvheadend: 4.2.6 -> 4.2.7
Date: Sun, 14 Oct 2018 01:08:16 +0000
Message-ID: <48353.c429587952@nixpkgs.nixlore.dev>
In-Reply-To: <48353@nixpkgs.nixlore.dev>
References: <48353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48353#issuecomment-429587952
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48353&attempt_id=e45030da-c56b-4e67-9c76-b0e3bd146106)

Attempted: tvheadend

Partial log (click to expand)
```
Building src/webui/static/intl/tvh.zh-Hans.js.gz
WEBUI std finished
make[2]: Leaving directory '/private/tmp/nix-build-tvheadend-4.2.7.drv-0/source'
make -f Makefile.webui WEBUI=debug compile-debug
make[2]: Entering directory '/private/tmp/nix-build-tvheadend-4.2.7.drv-0/source'
WEBUI debug finished
make[2]: Leaving directory '/private/tmp/nix-build-tvheadend-4.2.7.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-tvheadend-4.2.7.drv-0/source'
builder for '/nix/store/ngghv267623rkcibggm3g23sjczhllml-tvheadend-4.2.7.drv' failed with exit code 2
error: build of '/nix/store/ngghv267623rkcibggm3g23sjczhllml-tvheadend-4.2.7.drv' failed
```
