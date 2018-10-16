From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] closurecompiler: 20180805 -> 20180910
Date: Tue, 16 Oct 2018 07:01:28 +0000
Message-ID: <48529.c430123866@nixpkgs.nixlore.dev>
In-Reply-To: <48529@nixpkgs.nixlore.dev>
References: <48529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48529#issuecomment-430123866
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48529&attempt_id=a2958081-c87f-4a2f-850a-2104771cca89)

Attempted: closurecompiler

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/plxdjqvfk0sik8i2ghhml7s5rwff8dm7-closure-compiler-20180910
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/plxdjqvfk0sik8i2ghhml7s5rwff8dm7-closure-compiler-20180910/bin
patching script interpreter paths in /nix/store/plxdjqvfk0sik8i2ghhml7s5rwff8dm7-closure-compiler-20180910
checking for references to /build in /nix/store/plxdjqvfk0sik8i2ghhml7s5rwff8dm7-closure-compiler-20180910...
/nix/store/plxdjqvfk0sik8i2ghhml7s5rwff8dm7-closure-compiler-20180910
```
