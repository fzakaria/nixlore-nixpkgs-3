From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xquartz: fix build
Date: Sat, 12 May 2018 20:08:26 +0000
Message-ID: <40407.c388579760@nixpkgs.nixlore.dev>
In-Reply-To: <40407@nixpkgs.nixlore.dev>
References: <40407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40407#issuecomment-388579760
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40407&attempt_id=916701bd-2f3e-4894-a186-5aa3a1c04d4d)

Attempted: xquartz

Partial log (click to expand)
```
no configure script, doing nothing
installing
post-installation fixup
gzipping man pages under /nix/store/6wbhfsqs3h3niidgcbwzpg3yg0apbcnf-xquartz/share/man/
strip is /nix/store/8v9y23q86l8y6kip8110m0d3343ar3al-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/6wbhfsqs3h3niidgcbwzpg3yg0apbcnf-xquartz/lib  /nix/store/6wbhfsqs3h3niidgcbwzpg3yg0apbcnf-xquartz/bin
patching script interpreter paths in /nix/store/6wbhfsqs3h3niidgcbwzpg3yg0apbcnf-xquartz
/nix/store/6wbhfsqs3h3niidgcbwzpg3yg0apbcnf-xquartz/bin/startx: interpreter directive changed from "/bin/sh" to "/nix/store/i2wr98av5x68cif4z9zzkq37i5ji74dq-bash-4.4-p12/bin/sh"
/nix/store/6wbhfsqs3h3niidgcbwzpg3yg0apbcnf-xquartz/lib/X11/xinit/privileged_startx.d/privileged: interpreter directive changed from "/bin/sh" to "/nix/store/i2wr98av5x68cif4z9zzkq37i5ji74dq-bash-4.4-p12/bin/sh"
/nix/store/6wbhfsqs3h3niidgcbwzpg3yg0apbcnf-xquartz
```
