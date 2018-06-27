From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmd: 6.4.0 -> 6.5.0
Date: Wed, 27 Jun 2018 23:59:33 +0000
Message-ID: <42685.c400867378@nixpkgs.nixlore.dev>
In-Reply-To: <42685@nixpkgs.nixlore.dev>
References: <42685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42685#issuecomment-400867378
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42685&attempt_id=4a71a241-1a24-45c6-8ce7-a7a70b709dbe)

Attempted: pmd

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bdx4wpxkh8xns0gk064l67vns5qryyjn-pmd-6.5.0
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bdx4wpxkh8xns0gk064l67vns5qryyjn-pmd-6.5.0/lib  /nix/store/bdx4wpxkh8xns0gk064l67vns5qryyjn-pmd-6.5.0/bin
patching script interpreter paths in /nix/store/bdx4wpxkh8xns0gk064l67vns5qryyjn-pmd-6.5.0
/nix/store/bdx4wpxkh8xns0gk064l67vns5qryyjn-pmd-6.5.0/bin/run.sh: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/bdx4wpxkh8xns0gk064l67vns5qryyjn-pmd-6.5.0...
/nix/store/bdx4wpxkh8xns0gk064l67vns5qryyjn-pmd-6.5.0
```
