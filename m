From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: use qt5.9 instead of latest qt5
Date: Sun, 24 Jun 2018 18:56:30 +0000
Message-ID: <42533.c399778998@nixpkgs.nixlore.dev>
In-Reply-To: <42533@nixpkgs.nixlore.dev>
References: <42533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42533#issuecomment-399778998
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42533&attempt_id=98443c26-a115-42c9-96e3-4d9f03448497)

Attempted: keepassxc

Partial log (click to expand)
```
shrinking /nix/store/as7mcvps3n6xphg2zsbvvzy0vhx721af-keepassxc-2.3.3/bin/keepassxc-cli
shrinking /nix/store/as7mcvps3n6xphg2zsbvvzy0vhx721af-keepassxc-2.3.3/bin/keepassxc-proxy
shrinking /nix/store/as7mcvps3n6xphg2zsbvvzy0vhx721af-keepassxc-2.3.3/bin/keepassxc
gzipping man pages under /nix/store/as7mcvps3n6xphg2zsbvvzy0vhx721af-keepassxc-2.3.3/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/as7mcvps3n6xphg2zsbvvzy0vhx721af-keepassxc-2.3.3/lib  /nix/store/as7mcvps3n6xphg2zsbvvzy0vhx721af-keepassxc-2.3.3/bin
patching script interpreter paths in /nix/store/as7mcvps3n6xphg2zsbvvzy0vhx721af-keepassxc-2.3.3
checking for references to /build in /nix/store/as7mcvps3n6xphg2zsbvvzy0vhx721af-keepassxc-2.3.3...
postPatchMkspecs
postPatchMkspecs
```
