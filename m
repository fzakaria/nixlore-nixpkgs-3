From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove confuse (duplicate) and pommed (obsolete)
Date: Sun, 25 Nov 2018 18:24:52 +0000
Message-ID: <51036.c441461160@nixpkgs.nixlore.dev>
In-Reply-To: <51036@nixpkgs.nixlore.dev>
References: <51036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51036#issuecomment-441461160
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51036&attempt_id=905d7299-19bd-46ff-be07-77ad27b72692)

Attempted: udisks_glue, dispad, bmon, xbursttools

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/v3piqj6myiqwfr9jq00sp8dq5vqi1rba-xburst-tools-2011-12-26
shrinking /nix/store/v3piqj6myiqwfr9jq00sp8dq5vqi1rba-xburst-tools-2011-12-26/bin/xbboot
shrinking /nix/store/v3piqj6myiqwfr9jq00sp8dq5vqi1rba-xburst-tools-2011-12-26/bin/usbboot
shrinking /nix/store/v3piqj6myiqwfr9jq00sp8dq5vqi1rba-xburst-tools-2011-12-26/bin/jzboot
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v3piqj6myiqwfr9jq00sp8dq5vqi1rba-xburst-tools-2011-12-26/bin
mipsel-unknown-linux-uclibc-strip is /nix/store/5pwkb222mnyqrc3i7kpl1fadsxz19igc-mipsel-unknown-linux-uclibc-binutils-2.30/bin/mipsel-unknown-linux-uclibc-strip
stripping (with command mipsel-unknown-linux-uclibc-strip and flags -S) in /nix/store/v3piqj6myiqwfr9jq00sp8dq5vqi1rba-xburst-tools-2011-12-26/bin
patching script interpreter paths in /nix/store/v3piqj6myiqwfr9jq00sp8dq5vqi1rba-xburst-tools-2011-12-26
checking for references to /build in /nix/store/v3piqj6myiqwfr9jq00sp8dq5vqi1rba-xburst-tools-2011-12-26...
```
