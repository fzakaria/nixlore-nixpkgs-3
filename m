From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] w_scan: 20161022 -> 20170107
Date: Sat, 10 Mar 2018 01:18:15 +0000
Message-ID: <36714.c371989698@nixpkgs.nixlore.dev>
In-Reply-To: <36714@nixpkgs.nixlore.dev>
References: <36714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36714#issuecomment-371989698
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36714&attempt_id=0f8abb18-8204-48b2-95dc-793244ffb2c7)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/w_scan-20170107'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/adn7yjv9sihl5grr6p751lk8k1brwzk5-w_scan-20170107
shrinking /nix/store/adn7yjv9sihl5grr6p751lk8k1brwzk5-w_scan-20170107/bin/w_scan
gzipping man pages under /nix/store/adn7yjv9sihl5grr6p751lk8k1brwzk5-w_scan-20170107/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/adn7yjv9sihl5grr6p751lk8k1brwzk5-w_scan-20170107/bin
patching script interpreter paths in /nix/store/adn7yjv9sihl5grr6p751lk8k1brwzk5-w_scan-20170107
checking for references to /build in /nix/store/adn7yjv9sihl5grr6p751lk8k1brwzk5-w_scan-20170107...
/nix/store/adn7yjv9sihl5grr6p751lk8k1brwzk5-w_scan-20170107
```
