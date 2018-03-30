From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add `gcompris` educational package
Date: Fri, 30 Mar 2018 16:23:20 +0000
Message-ID: <37377.c377562076@nixpkgs.nixlore.dev>
In-Reply-To: <37377@nixpkgs.nixlore.dev>
References: <37377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37377#issuecomment-377562076
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37377&attempt_id=8ee9b9b6-b682-4c05-9f82-079134e47030)

Attempted: gcompris

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6iac8bg0yal285a9sy3993nhbifyk2k3-gcompris-0.90
shrinking /nix/store/6iac8bg0yal285a9sy3993nhbifyk2k3-gcompris-0.90/bin/.gcompris-qt-wrapped
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6iac8bg0yal285a9sy3993nhbifyk2k3-gcompris-0.90/bin
/nix/store/6iac8bg0yal285a9sy3993nhbifyk2k3-gcompris-0.90
patching script interpreter paths in /nix/store/6iac8bg0yal285a9sy3993nhbifyk2k3-gcompris-0.90
checking for references to /tmp/nix-build-gcompris-0.90.drv-0 in /nix/store/6iac8bg0yal285a9sy3993nhbifyk2k3-gcompris-0.90...
postPatchMkspecs
postPatchMkspecs
```
