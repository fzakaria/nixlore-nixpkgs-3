From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.svn-all-fast-export: 1.0.11 -> 1.0.12
Date: Tue, 29 May 2018 17:02:09 +0000
Message-ID: <41213.c392855252@nixpkgs.nixlore.dev>
In-Reply-To: <41213@nixpkgs.nixlore.dev>
References: <41213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41213#issuecomment-392855252
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41213&attempt_id=48cf1014-f4eb-4f9c-b568-8fffcf30f029)

Attempted: gitAndTools.svn-all-fast-export

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5q7n6qgngr1x9xhn8xrasc6aj5g40jyy-svn-all-fast-export-1.0.12
shrinking /nix/store/5q7n6qgngr1x9xhn8xrasc6aj5g40jyy-svn-all-fast-export-1.0.12/bin/svn-all-fast-export
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5q7n6qgngr1x9xhn8xrasc6aj5g40jyy-svn-all-fast-export-1.0.12/bin
patching script interpreter paths in /nix/store/5q7n6qgngr1x9xhn8xrasc6aj5g40jyy-svn-all-fast-export-1.0.12
checking for references to /build in /nix/store/5q7n6qgngr1x9xhn8xrasc6aj5g40jyy-svn-all-fast-export-1.0.12...
postPatchMkspecs
postPatchMkspecs
/nix/store/5q7n6qgngr1x9xhn8xrasc6aj5g40jyy-svn-all-fast-export-1.0.12
```
