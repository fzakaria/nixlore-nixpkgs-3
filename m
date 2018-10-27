From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] znc: add configure options
Date: Sat, 27 Oct 2018 16:08:25 +0000
Message-ID: <48683.c433633315@nixpkgs.nixlore.dev>
In-Reply-To: <48683@nixpkgs.nixlore.dev>
References: <48683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48683#issuecomment-433633315
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48683&attempt_id=7d2d801d-9d2d-4794-a4c9-79c6750c1c28)

Attempted: znc, zncModules

Partial log (click to expand)
```
source root is source
patching sources
configuring
no configure script, doing nothing
building
Building "push.so" for ZNC 1.7.1... /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/ld: cannot find -lz
collect2: error: ld returned 1 exit status
[ !! ] Error while building "push.so"
builder for '/nix/store/i2qvvbynmsvrk16n9wxy2h8dw84g64x1-znc-push-git-2016-10-12.drv' failed with exit code 1
error: build of '/nix/store/b7d7fimrhxmmq9xh5xhms6c6lk8s1a1r-znc-backlog-git-2017-06-13.drv', '/nix/store/cinqmyqlb5lvfzil3xlg2csh5hwskxmi-znc-clientbuffer-git-2015-08-27.drv', '/nix/store/cxwgk6mwcjx5nsqc3bnsyc0r0vychkij-znc-privmsg-git-2015-02-22.drv', '/nix/store/i2qvvbynmsvrk16n9wxy2h8dw84g64x1-znc-push-git-2016-10-12.drv', '/nix/store/ja6vx5jhk2q0qfqfh28hvyc9c4c61lnf-znc-playback-git-2015-08-04.drv', '/nix/store/y95c32rk24m6v6zwk8f0zxq4il498qva-znc-fish-git-2014-10-10.drv' failed
```
