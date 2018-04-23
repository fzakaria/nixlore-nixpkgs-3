From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gpgme: 1.10.0 -> 1.11.1
Date: Mon, 23 Apr 2018 15:37:07 +0000
Message-ID: <39369.c383619936@nixpkgs.nixlore.dev>
In-Reply-To: <39369@nixpkgs.nixlore.dev>
References: <39369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39369#issuecomment-383619936
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39369&attempt_id=abab0515-1b2c-46f9-992f-e19d5ddb9e2f)

Attempted: notmuch

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/f77q8ghm0i7iqby6w418kfzl5md2xxnf-notmuch-0.26
shrinking /nix/store/f77q8ghm0i7iqby6w418kfzl5md2xxnf-notmuch-0.26/bin/notmuch
shrinking /nix/store/f77q8ghm0i7iqby6w418kfzl5md2xxnf-notmuch-0.26/lib/libnotmuch.so.5.0.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/f77q8ghm0i7iqby6w418kfzl5md2xxnf-notmuch-0.26/lib  /nix/store/f77q8ghm0i7iqby6w418kfzl5md2xxnf-notmuch-0.26/bin
patching script interpreter paths in /nix/store/f77q8ghm0i7iqby6w418kfzl5md2xxnf-notmuch-0.26
/nix/store/f77q8ghm0i7iqby6w418kfzl5md2xxnf-notmuch-0.26/bin/notmuch-emacs-mua: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/f77q8ghm0i7iqby6w418kfzl5md2xxnf-notmuch-0.26...
/nix/store/f77q8ghm0i7iqby6w418kfzl5md2xxnf-notmuch-0.26
```
