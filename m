From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texstudio: 2.12.6 -> 2.12.8
Date: Tue, 10 Apr 2018 06:49:08 +0000
Message-ID: <38663.c379992805@nixpkgs.nixlore.dev>
In-Reply-To: <38663@nixpkgs.nixlore.dev>
References: <38663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38663#issuecomment-379992805
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38663&attempt_id=147ea1f1-12bb-4c8c-b25c-c92d4b961023)

Attempted: texstudio

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/4dzy9rvbn46g5syaaql8zj44xlkwmjzb-texstudio-2.12.8
shrinking /nix/store/4dzy9rvbn46g5syaaql8zj44xlkwmjzb-texstudio-2.12.8/bin/texstudio
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/4dzy9rvbn46g5syaaql8zj44xlkwmjzb-texstudio-2.12.8/bin
patching script interpreter paths in /nix/store/4dzy9rvbn46g5syaaql8zj44xlkwmjzb-texstudio-2.12.8
checking for references to /build in /nix/store/4dzy9rvbn46g5syaaql8zj44xlkwmjzb-texstudio-2.12.8...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
/nix/store/4dzy9rvbn46g5syaaql8zj44xlkwmjzb-texstudio-2.12.8
```
