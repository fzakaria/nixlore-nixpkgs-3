From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.svn-all-fast-export: 1.0.12 -> 1.0.13
Date: Thu, 06 Sep 2018 17:38:49 +0000
Message-ID: <46173.c419180011@nixpkgs.nixlore.dev>
In-Reply-To: <46173@nixpkgs.nixlore.dev>
References: <46173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46173#issuecomment-419180011
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46173&attempt_id=aaf57d28-c8fa-4907-a476-fab72317e6f1)

Attempted: gitAndTools.svn-all-fast-export

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0pkcy71b9mxj7smwhzc79h4cab09jii7-svn-all-fast-export-1.0.13
shrinking /nix/store/0pkcy71b9mxj7smwhzc79h4cab09jii7-svn-all-fast-export-1.0.13/bin/svn-all-fast-export
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0pkcy71b9mxj7smwhzc79h4cab09jii7-svn-all-fast-export-1.0.13/bin
patching script interpreter paths in /nix/store/0pkcy71b9mxj7smwhzc79h4cab09jii7-svn-all-fast-export-1.0.13
checking for references to /build in /nix/store/0pkcy71b9mxj7smwhzc79h4cab09jii7-svn-all-fast-export-1.0.13...
postPatchMkspecs
postPatchMkspecs
/nix/store/0pkcy71b9mxj7smwhzc79h4cab09jii7-svn-all-fast-export-1.0.13
```
