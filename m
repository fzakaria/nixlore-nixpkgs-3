From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch: build with gmime2 for now
Date: Thu, 19 Apr 2018 13:56:42 +0000
Message-ID: <39146.c382745646@nixpkgs.nixlore.dev>
In-Reply-To: <39146@nixpkgs.nixlore.dev>
References: <39146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39146#issuecomment-382745646
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39146&attempt_id=ce4598ee-740a-4f71-95f4-a6feb61e888b)

Attempted: notmuch

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ywsblyfj23svbd0q75dmcjrjk1q73c10-notmuch-0.26.1
shrinking /nix/store/ywsblyfj23svbd0q75dmcjrjk1q73c10-notmuch-0.26.1/lib/libnotmuch.so.5.1.0
shrinking /nix/store/ywsblyfj23svbd0q75dmcjrjk1q73c10-notmuch-0.26.1/bin/notmuch
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ywsblyfj23svbd0q75dmcjrjk1q73c10-notmuch-0.26.1/lib  /nix/store/ywsblyfj23svbd0q75dmcjrjk1q73c10-notmuch-0.26.1/bin
patching script interpreter paths in /nix/store/ywsblyfj23svbd0q75dmcjrjk1q73c10-notmuch-0.26.1
/nix/store/ywsblyfj23svbd0q75dmcjrjk1q73c10-notmuch-0.26.1/bin/notmuch-emacs-mua: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/ywsblyfj23svbd0q75dmcjrjk1q73c10-notmuch-0.26.1...
/nix/store/ywsblyfj23svbd0q75dmcjrjk1q73c10-notmuch-0.26.1
```
