From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eccodes: 2.7.3 -> 2.8.0
Date: Thu, 28 Jun 2018 06:30:11 +0000
Message-ID: <42713.c400926851@nixpkgs.nixlore.dev>
In-Reply-To: <42713@nixpkgs.nixlore.dev>
References: <42713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42713#issuecomment-400926851
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42713&attempt_id=96b6d781-60a8-47b3-8776-9b70762cd0a0)

Attempted: eccodes

Partial log (click to expand)
```
shrinking /nix/store/j2316xffkx9984d7pr2a8kqz9rgb44pb-eccodes-2.8.0/bin/codes_count
shrinking /nix/store/j2316xffkx9984d7pr2a8kqz9rgb44pb-eccodes-2.8.0/bin/codes_info
shrinking /nix/store/j2316xffkx9984d7pr2a8kqz9rgb44pb-eccodes-2.8.0/lib/libeccodes_f90.so
shrinking /nix/store/j2316xffkx9984d7pr2a8kqz9rgb44pb-eccodes-2.8.0/lib/libeccodes.so
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j2316xffkx9984d7pr2a8kqz9rgb44pb-eccodes-2.8.0/lib  /nix/store/j2316xffkx9984d7pr2a8kqz9rgb44pb-eccodes-2.8.0/bin
patching script interpreter paths in /nix/store/j2316xffkx9984d7pr2a8kqz9rgb44pb-eccodes-2.8.0
/nix/store/j2316xffkx9984d7pr2a8kqz9rgb44pb-eccodes-2.8.0/bin/bufr_filter: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/j2316xffkx9984d7pr2a8kqz9rgb44pb-eccodes-2.8.0...
/nix/store/j2316xffkx9984d7pr2a8kqz9rgb44pb-eccodes-2.8.0
```
