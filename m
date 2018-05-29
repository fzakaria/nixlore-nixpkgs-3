From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backport #41213: gitAndTools.svn-all-fast-export: 1.0.11 -> 1.0.12
Date: Tue, 29 May 2018 16:57:23 +0000
Message-ID: <41214.c392853070@nixpkgs.nixlore.dev>
In-Reply-To: <41214@nixpkgs.nixlore.dev>
References: <41214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41214#issuecomment-392853070
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41214&attempt_id=1955cc79-9b3d-4879-b56a-222758054225)

Attempted: gitAndTools.svn-all-fast-export

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6pf219c8sklgl8d8xagxlczxaxk489zy-svn-all-fast-export-1.0.12
shrinking /nix/store/6pf219c8sklgl8d8xagxlczxaxk489zy-svn-all-fast-export-1.0.12/bin/svn-all-fast-export
strip is /nix/store/ppn001bfygzlqx4h50n9zgxc3kqv2d6k-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6pf219c8sklgl8d8xagxlczxaxk489zy-svn-all-fast-export-1.0.12/bin
patching script interpreter paths in /nix/store/6pf219c8sklgl8d8xagxlczxaxk489zy-svn-all-fast-export-1.0.12
checking for references to /build in /nix/store/6pf219c8sklgl8d8xagxlczxaxk489zy-svn-all-fast-export-1.0.12...
postPatchMkspecs
postPatchMkspecs
/nix/store/6pf219c8sklgl8d8xagxlczxaxk489zy-svn-all-fast-export-1.0.12
```
