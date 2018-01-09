From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fileshelter: init at 3.0.0
Date: Tue, 09 Jan 2018 16:43:49 +0000
Message-ID: <33438.r87581906@nixpkgs.nixlore.dev>
In-Reply-To: <33438@nixpkgs.nixlore.dev>
References: <33438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33438#pullrequestreview-87581906
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: aarch64-linux

```
make[3]: Leaving directory '/build/Firebird-2.5.7.27050-0/gen'
make[2]: *** [Makefile:233: gpre_boot] Error 2
make[2]: Leaving directory '/build/Firebird-2.5.7.27050-0/gen'
make[1]: *** [Makefile:227: ../gen/firebird/bin/gpre_static] Error 2
make[1]: Leaving directory '/build/Firebird-2.5.7.27050-0/gen'
make: *** [Makefile:6: firebird] Error 2
builder for '/nix/store/fm5vbp26kkrf4kw1skk50bh8z4bbv5bb-firebird-2.5.7.27050-0.drv' failed with exit code 2
cannot build derivation '/nix/store/an65r16gnal4r3w0pkn14b9prrkakgc4-wt-3.3.9.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/zj7lxdj421hxb532miq4rjs776ikl0fk-fileshelter.drv': 1 dependencies couldn't be built
error: build of '/nix/store/zj7lxdj421hxb532miq4rjs776ikl0fk-fileshelter.drv' failed
```
