From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.gitRemoteGcrypt: 1.0.0 -> 1.0.3
Date: Thu, 22 Mar 2018 18:53:37 +0000
Message-ID: <37646.c375419412@nixpkgs.nixlore.dev>
In-Reply-To: <37646@nixpkgs.nixlore.dev>
References: <37646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37646#issuecomment-375419412
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37646&attempt_id=9c72f42a-5903-499b-8f7c-88cd394a3908)

Attempted: gitAndTools.gitRemoteGcrypt

Partial log (click to expand)
```
Moving /nix/store/b2xsi65fq1n2bbk51rirkhbld71hys8d-git-remote-gcrypt-1.0.3/share/man to /nix/store/abgps4yfr7y1b3bpmwzqf0a0l0cm2i1x-git-remote-gcrypt-1.0.3-man/share/man
Removing empty /nix/store/b2xsi65fq1n2bbk51rirkhbld71hys8d-git-remote-gcrypt-1.0.3/share/ and (possibly) its parents
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/b2xsi65fq1n2bbk51rirkhbld71hys8d-git-remote-gcrypt-1.0.3/bin
patching script interpreter paths in /nix/store/b2xsi65fq1n2bbk51rirkhbld71hys8d-git-remote-gcrypt-1.0.3
/nix/store/b2xsi65fq1n2bbk51rirkhbld71hys8d-git-remote-gcrypt-1.0.3/bin/.git-remote-gcrypt-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/sh"
gzipping man pages under /nix/store/abgps4yfr7y1b3bpmwzqf0a0l0cm2i1x-git-remote-gcrypt-1.0.3-man/share/man/
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/abgps4yfr7y1b3bpmwzqf0a0l0cm2i1x-git-remote-gcrypt-1.0.3-man
/nix/store/b2xsi65fq1n2bbk51rirkhbld71hys8d-git-remote-gcrypt-1.0.3
```
