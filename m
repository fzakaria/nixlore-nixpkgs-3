From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fwupd: 1.0.5 update & cleanups
Date: Sun, 18 Feb 2018 14:59:12 +0000
Message-ID: <35065.c366521979@nixpkgs.nixlore.dev>
In-Reply-To: <35065@nixpkgs.nixlore.dev>
References: <35065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35065#issuecomment-366521979
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35065&attempt_id=275325a3-27bd-4e3f-be8e-333e7821caa2)

Partial log (click to expand)
```
--- stdout ---
/thunderbolt/basic:
--- stderr ---

(/build/fwupd-1.0.5/build/plugins/thunderbolt/thunderbolt-self-test:16711): FuPluginThunderbolt-WARNING **: Need to run within umockdev wrapper (umockdev-wrapper thunderbolt-self-test)!
-------

Full log written to /build/fwupd-1.0.5/build/meson-logs/testlog.txt
builder for '/nix/store/i5q7hd5ypjpdlgssg47cafx9vbl1gcrx-fwupd-1.0.5.drv' failed with exit code 1
error: build of '/nix/store/i5q7hd5ypjpdlgssg47cafx9vbl1gcrx-fwupd-1.0.5.drv' failed
```
