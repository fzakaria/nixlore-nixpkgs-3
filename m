From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musescore: 2.2.1 -> 2.3
Date: Wed, 04 Jul 2018 04:45:39 +0000
Message-ID: <42978.c402361681@nixpkgs.nixlore.dev>
In-Reply-To: <42978@nixpkgs.nixlore.dev>
References: <42978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42978#issuecomment-402361681
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42978&attempt_id=1cf69259-397a-41a8-ab11-cd271f25f52c)

Attempted: musescore

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ip42iwzyvc5vgmqi37anfxkkn5cmf0md-musescore-2.3
shrinking /nix/store/ip42iwzyvc5vgmqi37anfxkkn5cmf0md-musescore-2.3/bin/mscore
gzipping man pages under /nix/store/ip42iwzyvc5vgmqi37anfxkkn5cmf0md-musescore-2.3/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ip42iwzyvc5vgmqi37anfxkkn5cmf0md-musescore-2.3/bin
patching script interpreter paths in /nix/store/ip42iwzyvc5vgmqi37anfxkkn5cmf0md-musescore-2.3
checking for references to /build in /nix/store/ip42iwzyvc5vgmqi37anfxkkn5cmf0md-musescore-2.3...
postPatchMkspecs
/nix/store/ip42iwzyvc5vgmqi37anfxkkn5cmf0md-musescore-2.3
```
