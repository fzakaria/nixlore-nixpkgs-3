From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geoclue2: 2.4.7 -> 2.4.8
Date: Tue, 17 Apr 2018 17:19:47 +0000
Message-ID: <39051.c382073403@nixpkgs.nixlore.dev>
In-Reply-To: <39051@nixpkgs.nixlore.dev>
References: <39051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39051#issuecomment-382073403
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39051&attempt_id=c91d0abd-f424-49de-95a7-64a6699fa736)

Attempted: geoclue2

Partial log (click to expand)
```
shrinking /nix/store/a5kchi5czcpjzww2kkh0z8g27i83jbcj-glib-networking-2.56.0/lib/gio/modules/libgiognutls.so
shrinking /nix/store/a5kchi5czcpjzww2kkh0z8g27i83jbcj-glib-networking-2.56.0/lib/gio/modules/libgiognomeproxy.so
shrinking /nix/store/a5kchi5czcpjzww2kkh0z8g27i83jbcj-glib-networking-2.56.0/lib/gio/modules/libgiolibproxy.so
strip is /nix/store/hbn8i7224ahsrrm6zas7vik7sl0lqjn6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a5kchi5czcpjzww2kkh0z8g27i83jbcj-glib-networking-2.56.0/lib  /nix/store/a5kchi5czcpjzww2kkh0z8g27i83jbcj-glib-networking-2.56.0/libexec
patching script interpreter paths in /nix/store/a5kchi5czcpjzww2kkh0z8g27i83jbcj-glib-networking-2.56.0
checking for references to /build in /nix/store/a5kchi5czcpjzww2kkh0z8g27i83jbcj-glib-networking-2.56.0...
strip is /nix/store/hbn8i7224ahsrrm6zas7vik7sl0lqjn6-binutils-2.30/bin/strip
cannot build derivation '/nix/store/5sw13dc1aq73pl981ay9qpkyww2kfiih-geoclue-2.4.8.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/5sw13dc1aq73pl981ay9qpkyww2kfiih-geoclue-2.4.8.drv' failed
```
