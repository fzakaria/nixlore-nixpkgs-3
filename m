From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] profanity support for unix
Date: Thu, 31 Aug 2017 20:00:25 +0000
Message-ID: <28804.c326404760@nixpkgs.nixlore.dev>
In-Reply-To: <28804@nixpkgs.nixlore.dev>
References: <28804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28804#issuecomment-326404760
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Explanation for platforms variables:
It instruct nix and therefor hydra on which operating systems and architecture a package builds:
```
$ nix-repl
nix-repl> :l <nixpkgs>
nix-repl> lib.platforms.linux
[ "aarch64-linux" "armv5tel-linux" "armv6l-linux" "armv7l-linux" "mips64el-linux" "i686-linux" "x86_64-linux" ]
nix-repl> lib.platforms.unix
[ "aarch64-linux" "armv5tel-linux" "armv6l-linux" "armv7l-linux" "mips64el-linux" "i686-cygwin" "i686-freebsd" "i686-linux" "i686-netbsd" "i686-openbsd" "x86_64-cygwin" "x86_64-darwin" "x86_64-freebsd" "x86_64-linux" "x86_64-netbsd" "x86_64-openbsd" "x86_64-solaris" ]
```
