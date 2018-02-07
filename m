From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitAndTools.svn_all_fast_export: init at 1.0.11
Date: Wed, 07 Feb 2018 22:01:06 +0000
Message-ID: <34684.c363925549@nixpkgs.nixlore.dev>
In-Reply-To: <34684@nixpkgs.nixlore.dev>
References: <34684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34684#issuecomment-363925549
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34684&attempt_id=527a2b1e-0fc5-4735-9312-59b9d007b14a)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ikxamgvy9ndsvaz3594hsxk5qh5wzf65-svn-all-fast-export-1.0.11
shrinking /nix/store/ikxamgvy9ndsvaz3594hsxk5qh5wzf65-svn-all-fast-export-1.0.11/bin/svn-all-fast-export
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ikxamgvy9ndsvaz3594hsxk5qh5wzf65-svn-all-fast-export-1.0.11/bin
patching script interpreter paths in /nix/store/ikxamgvy9ndsvaz3594hsxk5qh5wzf65-svn-all-fast-export-1.0.11
checking for references to /build in /nix/store/ikxamgvy9ndsvaz3594hsxk5qh5wzf65-svn-all-fast-export-1.0.11...
postPatchMkspecs
postPatchMkspecs
/nix/store/ikxamgvy9ndsvaz3594hsxk5qh5wzf65-svn-all-fast-export-1.0.11
```
