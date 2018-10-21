From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geoclue2: 2.4.12 -> 2.5.1
Date: Sun, 21 Oct 2018 18:40:57 +0000
Message-ID: <48438.c431693155@nixpkgs.nixlore.dev>
In-Reply-To: <48438@nixpkgs.nixlore.dev>
References: <48438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48438#issuecomment-431693155
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48438&attempt_id=42e8d4eb-e502-448d-bbcb-dd38ff5eb8cc)

Attempted: geoclue2

Partial log (click to expand)
```
Build dir: /build/source/build
Build type: native build
WARNING: Unknown command line options: "auto_features"
This will become a hard error in a future Meson release.

meson.build:1:0: ERROR:  Meson version is 0.46.1 but project requires >= 0.47.2.

A full log can be found at /build/source/build/meson-logs/meson-log.txt
builder for '/nix/store/67lscv4nggziwapn34xdr4p076lcjh4q-geoclue-2.5.1.drv' failed with exit code 1
error: build of '/nix/store/67lscv4nggziwapn34xdr4p076lcjh4q-geoclue-2.5.1.drv' failed
```
