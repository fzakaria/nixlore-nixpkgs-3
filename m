From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: 0.35.0 -> 0.39.0
Date: Fri, 10 Mar 2017 21:14:05 +0000
Message-ID: <23725.c285786264@nixpkgs.nixlore.dev>
In-Reply-To: <23725@nixpkgs.nixlore.dev>
References: <23725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23725#issuecomment-285786264
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get error:

> source root is libhttpseverywhere-0.2.3
setting SOURCE_DATE_EPOCH to timestamp 1477361792 of file libhttpseverywhere-0.2.3/test/main.vala
patching sources
configuring
100   256  100   256    0     0    605      0 --:--:-- --:--:-- --:--:--   606

> /nix/store/nmzimmm6awzjl8czr17c8fmrdikhw0ma-stdenv/setup: line 884: meson.py: command not found
builder for ‘/nix/store/pqs3sh2fjmllv4v7748zwlwwwyns38xp-libhttpseverywhere-0.2.3.drv’ failed with exit code 127
error: build of ‘/nix/store/pqs3sh2fjmllv4v7748zwlwwwyns38xp-libhttpseverywhere-0.2.3.drv’ failed
The invocation of "nix-build -A libhttpseverywhere -A meson -A pitivi /home/ndowens/.nox/nixpkgs" failed
