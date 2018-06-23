From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xawtv: 3.104 -> 3.105
Date: Sat, 23 Jun 2018 16:27:26 +0000
Message-ID: <42440.c399690766@nixpkgs.nixlore.dev>
In-Reply-To: <42440@nixpkgs.nixlore.dev>
References: <42440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42440#issuecomment-399690766
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42440&attempt_id=8de366b5-4594-4bc0-b9f2-c23cb0f6344f)

Attempted: xawtv

Partial log (click to expand)
```
shrinking /nix/store/winnh8n5jgwzbsp5c8i3y5882fxjnvh5-xawtv-3.105/bin/showriff
shrinking /nix/store/winnh8n5jgwzbsp5c8i3y5882fxjnvh5-xawtv-3.105/bin/record
shrinking /nix/store/winnh8n5jgwzbsp5c8i3y5882fxjnvh5-xawtv-3.105/bin/dump-mixers
gzipping man pages under /nix/store/winnh8n5jgwzbsp5c8i3y5882fxjnvh5-xawtv-3.105/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/winnh8n5jgwzbsp5c8i3y5882fxjnvh5-xawtv-3.105/lib  /nix/store/winnh8n5jgwzbsp5c8i3y5882fxjnvh5-xawtv-3.105/bin
patching script interpreter paths in /nix/store/winnh8n5jgwzbsp5c8i3y5882fxjnvh5-xawtv-3.105
/nix/store/winnh8n5jgwzbsp5c8i3y5882fxjnvh5-xawtv-3.105/bin/subtitles: interpreter directive changed from " /bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/winnh8n5jgwzbsp5c8i3y5882fxjnvh5-xawtv-3.105...
/nix/store/winnh8n5jgwzbsp5c8i3y5882fxjnvh5-xawtv-3.105
```
