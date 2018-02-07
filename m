From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitAndTools.svn_all_fast_export: init at 1.0.11
Date: Wed, 07 Feb 2018 22:01:23 +0000
Message-ID: <34684.c363925633@nixpkgs.nixlore.dev>
In-Reply-To: <34684@nixpkgs.nixlore.dev>
References: <34684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34684#issuecomment-363925633
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34684&attempt_id=d5ceba57-4d8c-4d8e-91ad-216aa710d186)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/h7g9jw6s52xg2xvs7f459z764lns365m-svn-all-fast-export-1.0.11
shrinking /nix/store/h7g9jw6s52xg2xvs7f459z764lns365m-svn-all-fast-export-1.0.11/bin/svn-all-fast-export
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/h7g9jw6s52xg2xvs7f459z764lns365m-svn-all-fast-export-1.0.11/bin 
patching script interpreter paths in /nix/store/h7g9jw6s52xg2xvs7f459z764lns365m-svn-all-fast-export-1.0.11
checking for references to /tmp/nix-build-svn-all-fast-export-1.0.11.drv-0 in /nix/store/h7g9jw6s52xg2xvs7f459z764lns365m-svn-all-fast-export-1.0.11...
postPatchMkspecs
postPatchMkspecs
/nix/store/h7g9jw6s52xg2xvs7f459z764lns365m-svn-all-fast-export-1.0.11
```
