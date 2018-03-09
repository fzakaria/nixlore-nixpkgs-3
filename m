From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icoutils: 0.31.3 -> 0.32.2
Date: Fri, 09 Mar 2018 03:15:09 +0000
Message-ID: <36597.c371700690@nixpkgs.nixlore.dev>
In-Reply-To: <36597@nixpkgs.nixlore.dev>
References: <36597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36597#issuecomment-371700690
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36597&attempt_id=61c3efc5-0714-48ba-bf9b-689a8d8e1335)

Partial log (click to expand)
```
shrinking /nix/store/bkabiqznkhmpz32pnm7kpb7gnkrwjcl3-icoutils-0.32.2/bin/icotool
shrinking /nix/store/bkabiqznkhmpz32pnm7kpb7gnkrwjcl3-icoutils-0.32.2/bin/wrestool
gzipping man pages under /nix/store/bkabiqznkhmpz32pnm7kpb7gnkrwjcl3-icoutils-0.32.2/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bkabiqznkhmpz32pnm7kpb7gnkrwjcl3-icoutils-0.32.2/bin 
patching script interpreter paths in /nix/store/bkabiqznkhmpz32pnm7kpb7gnkrwjcl3-icoutils-0.32.2
/nix/store/bkabiqznkhmpz32pnm7kpb7gnkrwjcl3-icoutils-0.32.2/bin/.extresso-wrapped: interpreter directive changed from " /usr/bin/perl -w" to "/nix/store/s029gmjpgvm776wfb56naqny9qja9339-perl-5.24.3/bin/perl -w"
/nix/store/bkabiqznkhmpz32pnm7kpb7gnkrwjcl3-icoutils-0.32.2/bin/.genresscript-wrapped: interpreter directive changed from " /usr/bin/perl -w" to "/nix/store/s029gmjpgvm776wfb56naqny9qja9339-perl-5.24.3/bin/perl -w"
checking for references to /tmp/nix-build-icoutils-0.32.2.drv-0 in /nix/store/bkabiqznkhmpz32pnm7kpb7gnkrwjcl3-icoutils-0.32.2...
/nix/store/bkabiqznkhmpz32pnm7kpb7gnkrwjcl3-icoutils-0.32.2
```
