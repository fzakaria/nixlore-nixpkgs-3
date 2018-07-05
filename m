From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchwork-classic: fix typo in package name
Date: Thu, 05 Jul 2018 10:09:50 +0000
Message-ID: <43051.c402674190@nixpkgs.nixlore.dev>
In-Reply-To: <43051@nixpkgs.nixlore.dev>
References: <43051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43051#issuecomment-402674190
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43051&attempt_id=c1adbd4a-a821-4159-9eb8-221522bec961)

Attempted: patchwork-classic

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/14jrnhwq4qq3lvb33vykk1b8pp0a2xbw-patchwork-classic-2.12.0
shrinking /nix/store/14jrnhwq4qq3lvb33vykk1b8pp0a2xbw-patchwork-classic-2.12.0/opt/ssb-patchwork-electron/.ssb-patchwork-electron-wrapped
shrinking /nix/store/14jrnhwq4qq3lvb33vykk1b8pp0a2xbw-patchwork-classic-2.12.0/opt/ssb-patchwork-electron/libffmpeg.so
shrinking /nix/store/14jrnhwq4qq3lvb33vykk1b8pp0a2xbw-patchwork-classic-2.12.0/opt/ssb-patchwork-electron/libnode.so
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/14jrnhwq4qq3lvb33vykk1b8pp0a2xbw-patchwork-classic-2.12.0/bin
patching script interpreter paths in /nix/store/14jrnhwq4qq3lvb33vykk1b8pp0a2xbw-patchwork-classic-2.12.0
head: error writing 'standard output': Broken pipe
checking for references to /build in /nix/store/14jrnhwq4qq3lvb33vykk1b8pp0a2xbw-patchwork-classic-2.12.0...
/nix/store/14jrnhwq4qq3lvb33vykk1b8pp0a2xbw-patchwork-classic-2.12.0
```
