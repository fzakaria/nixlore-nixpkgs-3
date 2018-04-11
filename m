From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Build more commands from Apple's system_cmds
Date: Wed, 11 Apr 2018 03:39:50 +0000
Message-ID: <38715.c380317055@nixpkgs.nixlore.dev>
In-Reply-To: <38715@nixpkgs.nixlore.dev>
References: <38715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38715#issuecomment-380317055
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38715&attempt_id=946c8cf1-ae66-4082-8bf9-9f7fc3ca8d0e)

Attempted: darwin.system_cmds

Partial log (click to expand)
```
Building zdump
Building zic
Building zprint
installing
post-installation fixup
gzipping man pages under /nix/store/2jjhjj9frhw4zw9nsc8xn0405w58qzlv-system_cmds-osx-10.11.6/share/man/
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/2jjhjj9frhw4zw9nsc8xn0405w58qzlv-system_cmds-osx-10.11.6/bin
patching script interpreter paths in /nix/store/2jjhjj9frhw4zw9nsc8xn0405w58qzlv-system_cmds-osx-10.11.6
/nix/store/2jjhjj9frhw4zw9nsc8xn0405w58qzlv-system_cmds-osx-10.11.6
```
