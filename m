From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch: add missing "patchShebangs configure"
Date: Wed, 25 Apr 2018 13:37:31 +0000
Message-ID: <39481.c384289204@nixpkgs.nixlore.dev>
In-Reply-To: <39481@nixpkgs.nixlore.dev>
References: <39481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39481#issuecomment-384289204
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39481&attempt_id=04f8f64e-10a0-4810-ac30-9d038ef65d6a)

Attempted: notmuch

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w2391clnxay9xra369gs533midiq20b1-notmuch-0.26
shrinking /nix/store/w2391clnxay9xra369gs533midiq20b1-notmuch-0.26/bin/notmuch
shrinking /nix/store/w2391clnxay9xra369gs533midiq20b1-notmuch-0.26/lib/libnotmuch.so.5.0.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/w2391clnxay9xra369gs533midiq20b1-notmuch-0.26/lib  /nix/store/w2391clnxay9xra369gs533midiq20b1-notmuch-0.26/bin
patching script interpreter paths in /nix/store/w2391clnxay9xra369gs533midiq20b1-notmuch-0.26
/nix/store/w2391clnxay9xra369gs533midiq20b1-notmuch-0.26/bin/notmuch-emacs-mua: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/w2391clnxay9xra369gs533midiq20b1-notmuch-0.26...
/nix/store/w2391clnxay9xra369gs533midiq20b1-notmuch-0.26
```
