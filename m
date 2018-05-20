From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x2goclient: qt4 -> qt5
Date: Sun, 20 May 2018 19:46:12 +0000
Message-ID: <40811.c390506426@nixpkgs.nixlore.dev>
In-Reply-To: <40811@nixpkgs.nixlore.dev>
References: <40811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40811#issuecomment-390506426
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40811&attempt_id=90f6e8d5-2a40-49f2-87e7-aba54f7bbeac)

Attempted: x2goclient

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sf271blyd1wgjyakszi3rpq0z7lxjqsj-x2goclient-4.1.1.1
shrinking /nix/store/sf271blyd1wgjyakszi3rpq0z7lxjqsj-x2goclient-4.1.1.1/bin/.x2goclient-wrapped
gzipping man pages under /nix/store/sf271blyd1wgjyakszi3rpq0z7lxjqsj-x2goclient-4.1.1.1/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sf271blyd1wgjyakszi3rpq0z7lxjqsj-x2goclient-4.1.1.1/bin
patching script interpreter paths in /nix/store/sf271blyd1wgjyakszi3rpq0z7lxjqsj-x2goclient-4.1.1.1
checking for references to /build in /nix/store/sf271blyd1wgjyakszi3rpq0z7lxjqsj-x2goclient-4.1.1.1...
postPatchMkspecs
/nix/store/sf271blyd1wgjyakszi3rpq0z7lxjqsj-x2goclient-4.1.1.1
```
