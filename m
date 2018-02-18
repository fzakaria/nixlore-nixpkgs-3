From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fwupd: 1.0.5 update & cleanups
Date: Sun, 18 Feb 2018 14:20:58 +0000
Message-ID: <35065.c366519484@nixpkgs.nixlore.dev>
In-Reply-To: <35065@nixpkgs.nixlore.dev>
References: <35065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35065#issuecomment-366519484
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35065&attempt_id=123c9f27-39c6-4e05-9184-3bd33d43cd3f)

Partial log (click to expand)
```
11/11 synapticsmst-self-test                  OK       0.01 s

OK:        10
FAIL:       1
SKIP:       0
TIMEOUT:    0

Full log written to /build/fwupd-1.0.5/build/meson-logs/testlog.txt
builder for '/nix/store/a576dhlyl2fqc57gx49bl3yqvrw9sf3j-fwupd-1.0.5.drv' failed with exit code 1
error: build of '/nix/store/a576dhlyl2fqc57gx49bl3yqvrw9sf3j-fwupd-1.0.5.drv' failed
```
