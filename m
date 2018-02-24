From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch: Fix configure invocation
Date: Sat, 24 Feb 2018 08:54:20 +0000
Message-ID: <35442.c368212723@nixpkgs.nixlore.dev>
In-Reply-To: <35442@nixpkgs.nixlore.dev>
References: <35442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35442#issuecomment-368212723
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35442&attempt_id=384da72f-9f88-4792-a153-8934e74cdfef)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wdw2w2l2armz3q4ri56hanxhgl37d0zp-notmuch-0.26
shrinking /nix/store/wdw2w2l2armz3q4ri56hanxhgl37d0zp-notmuch-0.26/bin/notmuch
shrinking /nix/store/wdw2w2l2armz3q4ri56hanxhgl37d0zp-notmuch-0.26/lib/libnotmuch.so.5.0.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/wdw2w2l2armz3q4ri56hanxhgl37d0zp-notmuch-0.26/lib  /nix/store/wdw2w2l2armz3q4ri56hanxhgl37d0zp-notmuch-0.26/bin 
patching script interpreter paths in /nix/store/wdw2w2l2armz3q4ri56hanxhgl37d0zp-notmuch-0.26
/nix/store/wdw2w2l2armz3q4ri56hanxhgl37d0zp-notmuch-0.26/bin/notmuch-emacs-mua: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-notmuch-0.26.drv-0 in /nix/store/wdw2w2l2armz3q4ri56hanxhgl37d0zp-notmuch-0.26...
/nix/store/wdw2w2l2armz3q4ri56hanxhgl37d0zp-notmuch-0.26
```
