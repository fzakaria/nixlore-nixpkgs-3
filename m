From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix hydron service, update hydron and meguca
Date: Thu, 16 Aug 2018 07:26:05 +0000
Message-ID: <45098.c413451829@nixpkgs.nixlore.dev>
In-Reply-To: <45098@nixpkgs.nixlore.dev>
References: <45098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45098#issuecomment-413451829
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45098&attempt_id=c330b2be-1abe-4b30-a7ed-ae1a3201c4cc)

Attempted: hydron

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yvnmr5cc38309hh254nbvbp4sc8jrbzg-hydron-unstable-2018-08-15-bin
shrinking /nix/store/yvnmr5cc38309hh254nbvbp4sc8jrbzg-hydron-unstable-2018-08-15-bin/bin/hydron
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yvnmr5cc38309hh254nbvbp4sc8jrbzg-hydron-unstable-2018-08-15-bin/bin
patching script interpreter paths in /nix/store/yvnmr5cc38309hh254nbvbp4sc8jrbzg-hydron-unstable-2018-08-15-bin
checking for references to /build in /nix/store/yvnmr5cc38309hh254nbvbp4sc8jrbzg-hydron-unstable-2018-08-15-bin...
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
/nix/store/yvnmr5cc38309hh254nbvbp4sc8jrbzg-hydron-unstable-2018-08-15-bin
```
