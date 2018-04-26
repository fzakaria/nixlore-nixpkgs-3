From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwinfo: 21.52 -> 21.53
Date: Thu, 26 Apr 2018 12:43:05 +0000
Message-ID: <39546.c384627275@nixpkgs.nixlore.dev>
In-Reply-To: <39546@nixpkgs.nixlore.dev>
References: <39546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39546#issuecomment-384627275
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39546&attempt_id=b255d271-67cc-47f0-a24e-acd921d586d1)

Attempted: hwinfo

Partial log (click to expand)
```
shrinking /nix/store/l5qjsgis0jfilsabgpyda1css6blpq30-hwinfo-21.53/bin/mk_isdnhwdb
shrinking /nix/store/l5qjsgis0jfilsabgpyda1css6blpq30-hwinfo-21.53/bin/check_hd
shrinking /nix/store/l5qjsgis0jfilsabgpyda1css6blpq30-hwinfo-21.53/bin/hwinfo
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l5qjsgis0jfilsabgpyda1css6blpq30-hwinfo-21.53/lib  /nix/store/l5qjsgis0jfilsabgpyda1css6blpq30-hwinfo-21.53/bin
patching script interpreter paths in /nix/store/l5qjsgis0jfilsabgpyda1css6blpq30-hwinfo-21.53
/nix/store/l5qjsgis0jfilsabgpyda1css6blpq30-hwinfo-21.53/bin/getsysinfo: interpreter directive changed from " /bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/l5qjsgis0jfilsabgpyda1css6blpq30-hwinfo-21.53/bin/convert_hd: interpreter directive changed from " /usr/bin/perl" to "/nix/store/3qhzffjvl8gbiabikiqdnz4jhh9v84nz-perl-5.24.3/bin/perl"
checking for references to /build in /nix/store/l5qjsgis0jfilsabgpyda1css6blpq30-hwinfo-21.53...
/nix/store/l5qjsgis0jfilsabgpyda1css6blpq30-hwinfo-21.53
```
