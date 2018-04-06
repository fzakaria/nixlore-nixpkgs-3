From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch: 0.26 -> 0.26.1
Date: Fri, 06 Apr 2018 17:13:39 +0000
Message-ID: <38516.c379317847@nixpkgs.nixlore.dev>
In-Reply-To: <38516@nixpkgs.nixlore.dev>
References: <38516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38516#issuecomment-379317847
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38516&attempt_id=c7c85b7f-67ee-48fe-a206-bac98863af65)

Attempted: notmuch

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/05v4k89ni4phwyxvqskr0hji49b5fmck-notmuch-0.26.1
shrinking /nix/store/05v4k89ni4phwyxvqskr0hji49b5fmck-notmuch-0.26.1/bin/notmuch
shrinking /nix/store/05v4k89ni4phwyxvqskr0hji49b5fmck-notmuch-0.26.1/lib/libnotmuch.so.5.1.0
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/05v4k89ni4phwyxvqskr0hji49b5fmck-notmuch-0.26.1/lib  /nix/store/05v4k89ni4phwyxvqskr0hji49b5fmck-notmuch-0.26.1/bin
patching script interpreter paths in /nix/store/05v4k89ni4phwyxvqskr0hji49b5fmck-notmuch-0.26.1
/nix/store/05v4k89ni4phwyxvqskr0hji49b5fmck-notmuch-0.26.1/bin/notmuch-emacs-mua: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
checking for references to /tmp/nix-build-notmuch-0.26.1.drv-0 in /nix/store/05v4k89ni4phwyxvqskr0hji49b5fmck-notmuch-0.26.1...
/nix/store/05v4k89ni4phwyxvqskr0hji49b5fmck-notmuch-0.26.1
```
