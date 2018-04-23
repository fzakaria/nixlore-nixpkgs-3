From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmime3: 3.0.5 -> 3.2.0
Date: Mon, 23 Apr 2018 07:59:01 +0000
Message-ID: <39357.c383487920@nixpkgs.nixlore.dev>
In-Reply-To: <39357@nixpkgs.nixlore.dev>
References: <39357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39357#issuecomment-383487920
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39357&attempt_id=b15f90d1-5b09-41c1-becc-bd428b48bd10)

Attempted: notmuch

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dhbggacw74aq5hsr01120g8h23pz2467-notmuch-0.26.1
shrinking /nix/store/dhbggacw74aq5hsr01120g8h23pz2467-notmuch-0.26.1/lib/libnotmuch.so.5.1.0
shrinking /nix/store/dhbggacw74aq5hsr01120g8h23pz2467-notmuch-0.26.1/bin/notmuch
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dhbggacw74aq5hsr01120g8h23pz2467-notmuch-0.26.1/lib  /nix/store/dhbggacw74aq5hsr01120g8h23pz2467-notmuch-0.26.1/bin
patching script interpreter paths in /nix/store/dhbggacw74aq5hsr01120g8h23pz2467-notmuch-0.26.1
/nix/store/dhbggacw74aq5hsr01120g8h23pz2467-notmuch-0.26.1/bin/notmuch-emacs-mua: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/dhbggacw74aq5hsr01120g8h23pz2467-notmuch-0.26.1...
/nix/store/dhbggacw74aq5hsr01120g8h23pz2467-notmuch-0.26.1
```
