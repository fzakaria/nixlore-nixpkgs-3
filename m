From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reiserfsprogs: fix cross compilation
Date: Tue, 27 Nov 2018 21:22:49 +0000
Message-ID: <51144.c442221980@nixpkgs.nixlore.dev>
In-Reply-To: <51144@nixpkgs.nixlore.dev>
References: <51144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51144#issuecomment-442221980
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51144&attempt_id=d5ab4ff4-1952-4fbb-92ef-4eac015469c7)

Attempted: reiserfsprogs

Partial log (click to expand)
```
shrinking /nix/store/qs6npmfhz333sc1avsgyrkfzjpi55k4g-reiserfsprogs-3.6.24/sbin/resize_reiserfs
shrinking /nix/store/qs6npmfhz333sc1avsgyrkfzjpi55k4g-reiserfsprogs-3.6.24/sbin/debugreiserfs
shrinking /nix/store/qs6npmfhz333sc1avsgyrkfzjpi55k4g-reiserfsprogs-3.6.24/sbin/reiserfsck
gzipping man pages under /nix/store/qs6npmfhz333sc1avsgyrkfzjpi55k4g-reiserfsprogs-3.6.24/share/man/
strip is /nix/store/8ka8xfsc330vavalzkpsl2war3hfavb4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qs6npmfhz333sc1avsgyrkfzjpi55k4g-reiserfsprogs-3.6.24/sbin
patching script interpreter paths in /nix/store/qs6npmfhz333sc1avsgyrkfzjpi55k4g-reiserfsprogs-3.6.24
checking for references to /build/ in /nix/store/qs6npmfhz333sc1avsgyrkfzjpi55k4g-reiserfsprogs-3.6.24...
moving /nix/store/qs6npmfhz333sc1avsgyrkfzjpi55k4g-reiserfsprogs-3.6.24/sbin/* to /nix/store/qs6npmfhz333sc1avsgyrkfzjpi55k4g-reiserfsprogs-3.6.24/bin
/nix/store/qs6npmfhz333sc1avsgyrkfzjpi55k4g-reiserfsprogs-3.6.24
```
