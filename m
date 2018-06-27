From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Firefox 61
Date: Wed, 27 Jun 2018 07:49:43 +0000
Message-ID: <42631.c400576758@nixpkgs.nixlore.dev>
In-Reply-To: <42631@nixpkgs.nixlore.dev>
References: <42631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42631#issuecomment-400576758
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42631&attempt_id=e03b02c3-cb10-4b47-b6e2-4f1c55dcad89)

Attempted: firefox

Partial log (click to expand)
```
                ^
make[3]: Leaving directory '/build/firefox-61.0/obj-x86_64-pc-linux-gnu/layout/style'
make[3]: Leaving directory '/build/firefox-61.0/obj-x86_64-pc-linux-gnu/editor/libeditor'
make[2]: Leaving directory '/build/firefox-61.0/obj-x86_64-pc-linux-gnu'
make[1]: *** [/build/firefox-61.0/config/recurse.mk:33: compile] Error 2
make[1]: Leaving directory '/build/firefox-61.0/obj-x86_64-pc-linux-gnu'
make: *** [/build/firefox-61.0/config/rules.mk:418: default] Error 2
builder for '/nix/store/nim63rrrqwvq6ldliyb3vax7lv31028q-firefox-unwrapped-61.0.drv' failed with exit code 2
cannot build derivation '/nix/store/kclvky25dng8h960wizih72npays79s4-firefox-61.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/kclvky25dng8h960wizih72npays79s4-firefox-61.0.drv' failed
```
