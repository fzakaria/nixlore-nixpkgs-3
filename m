From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xawtv: 3.104 -> 3.105
Date: Tue, 03 Jul 2018 20:24:38 +0000
Message-ID: <42935.c402281841@nixpkgs.nixlore.dev>
In-Reply-To: <42935@nixpkgs.nixlore.dev>
References: <42935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42935#issuecomment-402281841
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42935&attempt_id=c922e371-85dd-425a-8140-4a77d21a49e0)

Attempted: xawtv

Partial log (click to expand)
```
shrinking /nix/store/yq0zx1fiv3a4q10gvpkf6dc2f4c46qw7-xawtv-3.105/bin/showriff
shrinking /nix/store/yq0zx1fiv3a4q10gvpkf6dc2f4c46qw7-xawtv-3.105/bin/record
shrinking /nix/store/yq0zx1fiv3a4q10gvpkf6dc2f4c46qw7-xawtv-3.105/bin/dump-mixers
gzipping man pages under /nix/store/yq0zx1fiv3a4q10gvpkf6dc2f4c46qw7-xawtv-3.105/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yq0zx1fiv3a4q10gvpkf6dc2f4c46qw7-xawtv-3.105/lib  /nix/store/yq0zx1fiv3a4q10gvpkf6dc2f4c46qw7-xawtv-3.105/bin
patching script interpreter paths in /nix/store/yq0zx1fiv3a4q10gvpkf6dc2f4c46qw7-xawtv-3.105
/nix/store/yq0zx1fiv3a4q10gvpkf6dc2f4c46qw7-xawtv-3.105/bin/subtitles: interpreter directive changed from " /bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/yq0zx1fiv3a4q10gvpkf6dc2f4c46qw7-xawtv-3.105...
/nix/store/yq0zx1fiv3a4q10gvpkf6dc2f4c46qw7-xawtv-3.105
```
