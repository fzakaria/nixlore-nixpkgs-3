From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backport #41213: gitAndTools.svn-all-fast-export: 1.0.11 -> 1.0.12
Date: Tue, 29 May 2018 16:57:09 +0000
Message-ID: <41214.c392852910@nixpkgs.nixlore.dev>
In-Reply-To: <41214@nixpkgs.nixlore.dev>
References: <41214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41214#issuecomment-392852910
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41214&attempt_id=d0b52624-ddec-437d-a6ae-d4dd3e4954d0)

Attempted: gitAndTools.svn-all-fast-export

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0r6amay180g0qrq0ryrhy4k91qdx6wrf-svn-all-fast-export-1.0.12
shrinking /nix/store/0r6amay180g0qrq0ryrhy4k91qdx6wrf-svn-all-fast-export-1.0.12/bin/svn-all-fast-export
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/0r6amay180g0qrq0ryrhy4k91qdx6wrf-svn-all-fast-export-1.0.12/bin
patching script interpreter paths in /nix/store/0r6amay180g0qrq0ryrhy4k91qdx6wrf-svn-all-fast-export-1.0.12
checking for references to /build in /nix/store/0r6amay180g0qrq0ryrhy4k91qdx6wrf-svn-all-fast-export-1.0.12...
postPatchMkspecs
postPatchMkspecs
/nix/store/0r6amay180g0qrq0ryrhy4k91qdx6wrf-svn-all-fast-export-1.0.12
```
