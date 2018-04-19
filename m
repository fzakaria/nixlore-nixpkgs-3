From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch: build with gmime2 for now
Date: Thu, 19 Apr 2018 10:26:31 +0000
Message-ID: <39146.c382686797@nixpkgs.nixlore.dev>
In-Reply-To: <39146@nixpkgs.nixlore.dev>
References: <39146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39146#issuecomment-382686797
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39146&attempt_id=81c81531-c2ec-4369-934d-d3376afda402)

Attempted: notmuch

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wia50gr1x8jgwdjy7wqp2xxv6lzdbgk5-notmuch-0.26.1
shrinking /nix/store/wia50gr1x8jgwdjy7wqp2xxv6lzdbgk5-notmuch-0.26.1/bin/notmuch
shrinking /nix/store/wia50gr1x8jgwdjy7wqp2xxv6lzdbgk5-notmuch-0.26.1/lib/libnotmuch.so.5.1.0
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wia50gr1x8jgwdjy7wqp2xxv6lzdbgk5-notmuch-0.26.1/lib  /nix/store/wia50gr1x8jgwdjy7wqp2xxv6lzdbgk5-notmuch-0.26.1/bin
patching script interpreter paths in /nix/store/wia50gr1x8jgwdjy7wqp2xxv6lzdbgk5-notmuch-0.26.1
/nix/store/wia50gr1x8jgwdjy7wqp2xxv6lzdbgk5-notmuch-0.26.1/bin/notmuch-emacs-mua: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/wia50gr1x8jgwdjy7wqp2xxv6lzdbgk5-notmuch-0.26.1...
/nix/store/wia50gr1x8jgwdjy7wqp2xxv6lzdbgk5-notmuch-0.26.1
```
