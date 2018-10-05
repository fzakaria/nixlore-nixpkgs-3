From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch: use test-database in checkPhase
Date: Fri, 05 Oct 2018 06:40:17 +0000
Message-ID: <47871.c427261897@nixpkgs.nixlore.dev>
In-Reply-To: <47871@nixpkgs.nixlore.dev>
References: <47871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47871#issuecomment-427261897
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47871&attempt_id=5676bf7f-450a-4af0-8105-880ee5b4f472)

Attempted: notmuch

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bncwgigwn6n6k8fr0wfl9pxdnbhq4852-notmuch-0.27
shrinking /nix/store/bncwgigwn6n6k8fr0wfl9pxdnbhq4852-notmuch-0.27/bin/notmuch
shrinking /nix/store/bncwgigwn6n6k8fr0wfl9pxdnbhq4852-notmuch-0.27/lib/libnotmuch.so.5.2.0
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bncwgigwn6n6k8fr0wfl9pxdnbhq4852-notmuch-0.27/lib  /nix/store/bncwgigwn6n6k8fr0wfl9pxdnbhq4852-notmuch-0.27/bin
patching script interpreter paths in /nix/store/bncwgigwn6n6k8fr0wfl9pxdnbhq4852-notmuch-0.27
/nix/store/bncwgigwn6n6k8fr0wfl9pxdnbhq4852-notmuch-0.27/bin/notmuch-emacs-mua: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/bncwgigwn6n6k8fr0wfl9pxdnbhq4852-notmuch-0.27...
/nix/store/bncwgigwn6n6k8fr0wfl9pxdnbhq4852-notmuch-0.27
```
