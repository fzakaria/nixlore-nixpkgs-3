From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmime3: 3.0.5 -> 3.2.0
Date: Mon, 23 Apr 2018 08:12:52 +0000
Message-ID: <39357.c383491472@nixpkgs.nixlore.dev>
In-Reply-To: <39357@nixpkgs.nixlore.dev>
References: <39357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39357#issuecomment-383491472
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39357&attempt_id=98f3b3c8-be8b-494b-8533-af17211f74ef)

Attempted: notmuch

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rvpfk08mkll5znw7hvxpshkzjsy61dpi-notmuch-0.26.1
shrinking /nix/store/rvpfk08mkll5znw7hvxpshkzjsy61dpi-notmuch-0.26.1/bin/notmuch
shrinking /nix/store/rvpfk08mkll5znw7hvxpshkzjsy61dpi-notmuch-0.26.1/lib/libnotmuch.so.5.1.0
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rvpfk08mkll5znw7hvxpshkzjsy61dpi-notmuch-0.26.1/lib  /nix/store/rvpfk08mkll5znw7hvxpshkzjsy61dpi-notmuch-0.26.1/bin
patching script interpreter paths in /nix/store/rvpfk08mkll5znw7hvxpshkzjsy61dpi-notmuch-0.26.1
/nix/store/rvpfk08mkll5znw7hvxpshkzjsy61dpi-notmuch-0.26.1/bin/notmuch-emacs-mua: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/rvpfk08mkll5znw7hvxpshkzjsy61dpi-notmuch-0.26.1...
/nix/store/rvpfk08mkll5znw7hvxpshkzjsy61dpi-notmuch-0.26.1
```
