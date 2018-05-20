From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutt: 1.9.5 -> 1.10.0
Date: Sun, 20 May 2018 23:23:42 +0000
Message-ID: <40846.c390520821@nixpkgs.nixlore.dev>
In-Reply-To: <40846@nixpkgs.nixlore.dev>
References: <40846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40846#issuecomment-390520821
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40846&attempt_id=5fdf2710-b5bb-4e54-b09a-92c20d3bb1b8)

Attempted: mutt

Partial log (click to expand)
```
shrinking /nix/store/y233fscbyhprpza1xn2b3b4nj44dg594-mutt-1.10.0/bin/mutt
gzipping man pages under /nix/store/y233fscbyhprpza1xn2b3b4nj44dg594-mutt-1.10.0/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y233fscbyhprpza1xn2b3b4nj44dg594-mutt-1.10.0/bin
patching script interpreter paths in /nix/store/y233fscbyhprpza1xn2b3b4nj44dg594-mutt-1.10.0
/nix/store/y233fscbyhprpza1xn2b3b4nj44dg594-mutt-1.10.0/bin/smime_keys: interpreter directive changed from " /usr/bin/perl -w" to "/nix/store/lind05r5ydb20phsj39zf7kyjkavwj02-perl-5.24.3/bin/perl -w"
/nix/store/y233fscbyhprpza1xn2b3b4nj44dg594-mutt-1.10.0/bin/flea: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/y233fscbyhprpza1xn2b3b4nj44dg594-mutt-1.10.0/bin/muttbug: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/y233fscbyhprpza1xn2b3b4nj44dg594-mutt-1.10.0...
/nix/store/y233fscbyhprpza1xn2b3b4nj44dg594-mutt-1.10.0
```
