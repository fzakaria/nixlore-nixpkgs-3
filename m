From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clipmenu: init at 5.4.0
Date: Fri, 13 Jul 2018 20:14:32 +0000
Message-ID: <43494.c404941710@nixpkgs.nixlore.dev>
In-Reply-To: <43494@nixpkgs.nixlore.dev>
References: <43494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43494#issuecomment-404941710
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43494&attempt_id=b249c0a8-0838-4f3e-9a36-435b98929c5e)

Attempted: clipmenu

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9pial04agjn8wh9jh9s4j56d8mh404n1-clipmenu-5.4.0
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9pial04agjn8wh9jh9s4j56d8mh404n1-clipmenu-5.4.0/bin
patching script interpreter paths in /nix/store/9pial04agjn8wh9jh9s4j56d8mh404n1-clipmenu-5.4.0
/nix/store/9pial04agjn8wh9jh9s4j56d8mh404n1-clipmenu-5.4.0/bin/.clipmenud-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/9pial04agjn8wh9jh9s4j56d8mh404n1-clipmenu-5.4.0/bin/.clipmenu-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/9pial04agjn8wh9jh9s4j56d8mh404n1-clipmenu-5.4.0/bin/.clipdel-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/9pial04agjn8wh9jh9s4j56d8mh404n1-clipmenu-5.4.0...
/nix/store/9pial04agjn8wh9jh9s4j56d8mh404n1-clipmenu-5.4.0
```
