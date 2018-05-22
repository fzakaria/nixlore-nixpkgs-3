From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakoune-unstable: 2018-03-22 -> 2018-05-21, debug mode disabled
Date: Tue, 22 May 2018 00:19:50 +0000
Message-ID: <40889.c390824086@nixpkgs.nixlore.dev>
In-Reply-To: <40889@nixpkgs.nixlore.dev>
References: <40889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40889#issuecomment-390824086
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40889&attempt_id=8a6722d2-7595-4c45-8a18-7d0777c029d1)

Attempted: kakoune

Partial log (click to expand)
```
[ -e /nix/store/hxyx0l589xyv70cnfx7jmxcby0ah5jfq-kakoune-unstable-2018-05-21/share/kak/autoload ] || ln -s rc /nix/store/hxyx0l589xyv70cnfx7jmxcby0ah5jfq-kakoune-unstable-2018-05-21/share/kak/autoload
install -m 0644 ../colors/* /nix/store/hxyx0l589xyv70cnfx7jmxcby0ah5jfq-kakoune-unstable-2018-05-21/share/kak/colors
install -m 0644 ../README.asciidoc /nix/store/hxyx0l589xyv70cnfx7jmxcby0ah5jfq-kakoune-unstable-2018-05-21/share/doc/kak
install -m 0644 ../doc/kak.1.gz /nix/store/hxyx0l589xyv70cnfx7jmxcby0ah5jfq-kakoune-unstable-2018-05-21/share/man/man1
post-installation fixup
gzipping man pages under /nix/store/hxyx0l589xyv70cnfx7jmxcby0ah5jfq-kakoune-unstable-2018-05-21/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/hxyx0l589xyv70cnfx7jmxcby0ah5jfq-kakoune-unstable-2018-05-21/bin
patching script interpreter paths in /nix/store/hxyx0l589xyv70cnfx7jmxcby0ah5jfq-kakoune-unstable-2018-05-21
/nix/store/hxyx0l589xyv70cnfx7jmxcby0ah5jfq-kakoune-unstable-2018-05-21
```
