From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch: 0.26.2 -> 0.27
Date: Thu, 14 Jun 2018 10:13:08 +0000
Message-ID: <41986.c397244580@nixpkgs.nixlore.dev>
In-Reply-To: <41986@nixpkgs.nixlore.dev>
References: <41986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41986#issuecomment-397244580
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41986&attempt_id=34bef457-f6d8-47d2-8087-6a979406be20)

Attempted: notmuch

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ys1zk0bs89xj62ywivk63lp7vcg2kqij-notmuch-0.27
shrinking /nix/store/ys1zk0bs89xj62ywivk63lp7vcg2kqij-notmuch-0.27/bin/notmuch
shrinking /nix/store/ys1zk0bs89xj62ywivk63lp7vcg2kqij-notmuch-0.27/lib/libnotmuch.so.5.2.0
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ys1zk0bs89xj62ywivk63lp7vcg2kqij-notmuch-0.27/lib  /nix/store/ys1zk0bs89xj62ywivk63lp7vcg2kqij-notmuch-0.27/bin
patching script interpreter paths in /nix/store/ys1zk0bs89xj62ywivk63lp7vcg2kqij-notmuch-0.27
/nix/store/ys1zk0bs89xj62ywivk63lp7vcg2kqij-notmuch-0.27/bin/notmuch-emacs-mua: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/ys1zk0bs89xj62ywivk63lp7vcg2kqij-notmuch-0.27...
/nix/store/ys1zk0bs89xj62ywivk63lp7vcg2kqij-notmuch-0.27
```
