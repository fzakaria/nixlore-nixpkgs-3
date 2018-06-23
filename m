From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcircuit: 3.9.73 -> 3.10.10
Date: Sat, 23 Jun 2018 11:35:27 +0000
Message-ID: <42418.c399669272@nixpkgs.nixlore.dev>
In-Reply-To: <42418@nixpkgs.nixlore.dev>
References: <42418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42418#issuecomment-399669272
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42418&attempt_id=e2cffa1d-1f01-47f7-9e8f-cd5d790e1020)

Attempted: xcircuit

Partial log (click to expand)
```
shrinking /nix/store/hy7kscmhyfxflkip3d6pz2fpl5495g3p-xcircuit-3.10.10/lib/xcircuit-3.10/xcircdnull
shrinking /nix/store/hy7kscmhyfxflkip3d6pz2fpl5495g3p-xcircuit-3.10.10/lib/xcircuit-3.10/xcircexec
shrinking /nix/store/hy7kscmhyfxflkip3d6pz2fpl5495g3p-xcircuit-3.10.10/lib/xcircuit-3.10/xcircuit.so
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hy7kscmhyfxflkip3d6pz2fpl5495g3p-xcircuit-3.10.10/lib  /nix/store/hy7kscmhyfxflkip3d6pz2fpl5495g3p-xcircuit-3.10.10/bin
patching script interpreter paths in /nix/store/hy7kscmhyfxflkip3d6pz2fpl5495g3p-xcircuit-3.10.10
/nix/store/hy7kscmhyfxflkip3d6pz2fpl5495g3p-xcircuit-3.10.10/bin/xcircuit: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/hy7kscmhyfxflkip3d6pz2fpl5495g3p-xcircuit-3.10.10/lib/xcircuit-3.10/tkcon.tcl: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/hy7kscmhyfxflkip3d6pz2fpl5495g3p-xcircuit-3.10.10...
/nix/store/hy7kscmhyfxflkip3d6pz2fpl5495g3p-xcircuit-3.10.10
```
