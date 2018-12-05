From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gimp: fix on Darwin (18.09)
Date: Wed, 05 Dec 2018 04:18:13 +0000
Message-ID: <51470.c444353319@nixpkgs.nixlore.dev>
In-Reply-To: <51470@nixpkgs.nixlore.dev>
References: <51470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51470#issuecomment-444353319
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to fail on Darwin
```
dyld: Library not loaded: @rpath/libgexiv2.2.dylib
  Referenced from: /nix/store/wjbnazzry07hzfnz1iyhvb8cqmksfwg7-gegl-0.4.8-dev/bin/gegl
  Reason: image not found
```
 * https://github.com/NixOS/nixpkgs/pull/51470/checks?check_run_id=37235033
