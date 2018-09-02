From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: Add terminfo attr
Date: Sun, 02 Sep 2018 19:07:00 +0000
Message-ID: <45953.c417952880@nixpkgs.nixlore.dev>
In-Reply-To: <45953@nixpkgs.nixlore.dev>
References: <45953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45953#issuecomment-417952880
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45953&attempt_id=3ae3daf1-1ad1-4406-81f8-77a758fc1031)

Attempted: kitty

Partial log (click to expand)
```
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8vajaq5xi69hawaaad788g5m2sdrai9s-kitty-0.11.3/lib  /nix/store/8vajaq5xi69hawaaad788g5m2sdrai9s-kitty-0.11.3/bin
patching script interpreter paths in /nix/store/8vajaq5xi69hawaaad788g5m2sdrai9s-kitty-0.11.3
/nix/store/8vajaq5xi69hawaaad788g5m2sdrai9s-kitty-0.11.3/lib/kitty/kitty/launcher/kitty: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/sb88r9crdhinhkm6vpxwzf5zmij86p8v-python3-3.6.6/bin/python3"
checking for references to /build in /nix/store/8vajaq5xi69hawaaad788g5m2sdrai9s-kitty-0.11.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/pjpa8vz67fak1izpn2gb2ab32wly7j8s-kitty-0.11.3-terminfo
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/pjpa8vz67fak1izpn2gb2ab32wly7j8s-kitty-0.11.3-terminfo
checking for references to /build in /nix/store/pjpa8vz67fak1izpn2gb2ab32wly7j8s-kitty-0.11.3-terminfo...
/nix/store/8vajaq5xi69hawaaad788g5m2sdrai9s-kitty-0.11.3
```
