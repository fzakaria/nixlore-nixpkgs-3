From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add licenses
Date: Thu, 11 Oct 2018 21:17:38 +0000
Message-ID: <45282.c429121847@nixpkgs.nixlore.dev>
In-Reply-To: <45282@nixpkgs.nixlore.dev>
References: <45282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45282#issuecomment-429121847
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45282&attempt_id=32098998-b032-485e-b939-93c4d6f88a36)

Attempted: pkgsCross.armv7l-hf-multiplatform.systemd

Partial log (click to expand)
```
Message: Using /nix/store/kpqhni9nriinb5zhzkc8mcgc4cvbi2g6-kbd-2.0.4-armv7l-unknown-linux-gnueabihf/bin/setfont for setfont
Program gperf found: YES (/nix/store/pnv2bsasz1a2dkmc5cyw02y71gfwx9vp-gperf-3.1/bin/gperf)
Message: gperf len type is size_t
Has header "sys/capability.h": NO

meson.build:597:8: ERROR:  Problem encountered: POSIX caps headers not found

A full log can be found at /build/source/build/meson-logs/meson-log.txt
builder for '/nix/store/fxbdh2jw5vw8mfjb48a1pav856qhf9hx-systemd-239-armv7l-unknown-linux-gnueabihf.drv' failed with exit code 1
error: build of '/nix/store/fxbdh2jw5vw8mfjb48a1pav856qhf9hx-systemd-239-armv7l-unknown-linux-gnueabihf.drv' failed
```
