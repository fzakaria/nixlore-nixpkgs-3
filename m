From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Firefox 61
Date: Wed, 27 Jun 2018 09:47:17 +0000
Message-ID: <42631.c400611657@nixpkgs.nixlore.dev>
In-Reply-To: <42631@nixpkgs.nixlore.dev>
References: <42631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42631#issuecomment-400611657
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42631&attempt_id=06f89a90-fb77-4a1f-a905-54c1330a449b)

Attempted: firefox

Partial log (click to expand)
```
                       ^~~
make[3]: Leaving directory '/build/firefox-61.0/obj-x86_64-pc-linux-gnu/layout/base'
make[3]: Leaving directory '/build/firefox-61.0/obj-x86_64-pc-linux-gnu/layout/style'
make[2]: Leaving directory '/build/firefox-61.0/obj-x86_64-pc-linux-gnu'
make[1]: *** [/build/firefox-61.0/config/recurse.mk:33: compile] Error 2
make[1]: Leaving directory '/build/firefox-61.0/obj-x86_64-pc-linux-gnu'
make: *** [/build/firefox-61.0/config/rules.mk:418: default] Error 2
builder for '/nix/store/fwmyhb5z92bb21brgzjzprcygz7f0wzd-firefox-unwrapped-61.0.drv' failed with exit code 2
cannot build derivation '/nix/store/id2xp4wl53gs4608js8zr8bd5w9m8480-firefox-61.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/id2xp4wl53gs4608js8zr8bd5w9m8480-firefox-61.0.drv' failed
```
