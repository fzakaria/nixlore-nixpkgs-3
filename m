From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] accounts-qt: 1.13 -> 1.15
Date: Sun, 25 Mar 2018 06:50:35 +0000
Message-ID: <37625.c375949601@nixpkgs.nixlore.dev>
In-Reply-To: <37625@nixpkgs.nixlore.dev>
References: <37625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37625#issuecomment-375949601
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37625&attempt_id=131fd5de-06f5-4568-8f92-bf8cfea2dbc3)

Attempted: accounts-qt

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/k4bdh7chs7xlkz0fyaw4hvs6aas4zwi7-accounts-qt-1.15
shrinking /nix/store/k4bdh7chs7xlkz0fyaw4hvs6aas4zwi7-accounts-qt-1.15/bin/accountstest
shrinking /nix/store/k4bdh7chs7xlkz0fyaw4hvs6aas4zwi7-accounts-qt-1.15/lib/libaccounts-qt5.so.1.3.0
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/k4bdh7chs7xlkz0fyaw4hvs6aas4zwi7-accounts-qt-1.15/lib  /nix/store/k4bdh7chs7xlkz0fyaw4hvs6aas4zwi7-accounts-qt-1.15/bin
patching script interpreter paths in /nix/store/k4bdh7chs7xlkz0fyaw4hvs6aas4zwi7-accounts-qt-1.15
checking for references to /build in /nix/store/k4bdh7chs7xlkz0fyaw4hvs6aas4zwi7-accounts-qt-1.15...
postPatchMkspecs
postPatchMkspecs
```
