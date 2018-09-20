From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ioping: 1.0 -> 1.1
Date: Thu, 20 Sep 2018 19:07:34 +0000
Message-ID: <47036.c423298205@nixpkgs.nixlore.dev>
In-Reply-To: <47036@nixpkgs.nixlore.dev>
References: <47036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47036#issuecomment-423298205
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47036&attempt_id=d29ea4a8-9474-4b42-b9b9-2f9b7dbfaa79)

Attempted: ioping

Partial log (click to expand)
```
mkdir -p /nix/store/lnf2i8s4r71pmwlxld8nwbqnkx6j1175-ioping-1.1/bin
install -m 0755 ioping /nix/store/lnf2i8s4r71pmwlxld8nwbqnkx6j1175-ioping-1.1/bin
mkdir -p /nix/store/lnf2i8s4r71pmwlxld8nwbqnkx6j1175-ioping-1.1/share/man/man1
install -m 644 ioping.1 /nix/store/lnf2i8s4r71pmwlxld8nwbqnkx6j1175-ioping-1.1/share/man/man1
post-installation fixup
gzipping man pages under /nix/store/lnf2i8s4r71pmwlxld8nwbqnkx6j1175-ioping-1.1/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/lnf2i8s4r71pmwlxld8nwbqnkx6j1175-ioping-1.1/bin
patching script interpreter paths in /nix/store/lnf2i8s4r71pmwlxld8nwbqnkx6j1175-ioping-1.1
/nix/store/lnf2i8s4r71pmwlxld8nwbqnkx6j1175-ioping-1.1
```
