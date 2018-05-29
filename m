From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.svn-all-fast-export: 1.0.11 -> 1.0.12
Date: Tue, 29 May 2018 17:04:59 +0000
Message-ID: <41213.c392856380@nixpkgs.nixlore.dev>
In-Reply-To: <41213@nixpkgs.nixlore.dev>
References: <41213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41213#issuecomment-392856380
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41213&attempt_id=7e1d0250-cd11-49fb-a577-42c573ecd4a4)

Attempted: gitAndTools.svn-all-fast-export

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0mvxzq6iiv7zq0bia2s96ngr4rh2nib0-svn-all-fast-export-1.0.12
shrinking /nix/store/0mvxzq6iiv7zq0bia2s96ngr4rh2nib0-svn-all-fast-export-1.0.12/bin/svn-all-fast-export
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0mvxzq6iiv7zq0bia2s96ngr4rh2nib0-svn-all-fast-export-1.0.12/bin
patching script interpreter paths in /nix/store/0mvxzq6iiv7zq0bia2s96ngr4rh2nib0-svn-all-fast-export-1.0.12
checking for references to /build in /nix/store/0mvxzq6iiv7zq0bia2s96ngr4rh2nib0-svn-all-fast-export-1.0.12...
postPatchMkspecs
postPatchMkspecs
/nix/store/0mvxzq6iiv7zq0bia2s96ngr4rh2nib0-svn-all-fast-export-1.0.12
```
