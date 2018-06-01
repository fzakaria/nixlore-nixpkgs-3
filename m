From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mapmap: init at 0.6.1
Date: Fri, 01 Jun 2018 21:23:28 +0000
Message-ID: <41228.c394012738@nixpkgs.nixlore.dev>
In-Reply-To: <41228@nixpkgs.nixlore.dev>
References: <41228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41228#issuecomment-394012738
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41228&attempt_id=38d2e8df-6155-463a-9242-466117570e5e)

Attempted: mapmap

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qxh2lrh5wbb667mm1a4zxk9bwm2ch2ps-mapmap-0.6.1
shrinking /nix/store/qxh2lrh5wbb667mm1a4zxk9bwm2ch2ps-mapmap-0.6.1/bin/mapmap
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qxh2lrh5wbb667mm1a4zxk9bwm2ch2ps-mapmap-0.6.1/bin
patching script interpreter paths in /nix/store/qxh2lrh5wbb667mm1a4zxk9bwm2ch2ps-mapmap-0.6.1
checking for references to /build in /nix/store/qxh2lrh5wbb667mm1a4zxk9bwm2ch2ps-mapmap-0.6.1...
postPatchMkspecs
postPatchMkspecs
/nix/store/qxh2lrh5wbb667mm1a4zxk9bwm2ch2ps-mapmap-0.6.1
```
