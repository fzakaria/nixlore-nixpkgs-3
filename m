From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.svn-all-fast-export: 1.0.12 -> 1.0.13
Date: Thu, 06 Sep 2018 17:39:42 +0000
Message-ID: <46173.c419180288@nixpkgs.nixlore.dev>
In-Reply-To: <46173@nixpkgs.nixlore.dev>
References: <46173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46173#issuecomment-419180288
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46173&attempt_id=d7a75696-8530-4b90-b6ce-fc89d7944adf)

Attempted: gitAndTools.svn-all-fast-export

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/r8gbzzksajkrq72why4dnklap3fjx1z8-svn-all-fast-export-1.0.13
shrinking /nix/store/r8gbzzksajkrq72why4dnklap3fjx1z8-svn-all-fast-export-1.0.13/bin/svn-all-fast-export
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r8gbzzksajkrq72why4dnklap3fjx1z8-svn-all-fast-export-1.0.13/bin
patching script interpreter paths in /nix/store/r8gbzzksajkrq72why4dnklap3fjx1z8-svn-all-fast-export-1.0.13
checking for references to /build in /nix/store/r8gbzzksajkrq72why4dnklap3fjx1z8-svn-all-fast-export-1.0.13...
postPatchMkspecs
postPatchMkspecs
/nix/store/r8gbzzksajkrq72why4dnklap3fjx1z8-svn-all-fast-export-1.0.13
```
