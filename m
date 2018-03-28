From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svn-all-fast-export: update patch
Date: Wed, 28 Mar 2018 00:38:12 +0000
Message-ID: <37951.c376720795@nixpkgs.nixlore.dev>
In-Reply-To: <37951@nixpkgs.nixlore.dev>
References: <37951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37951#issuecomment-376720795
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37951&attempt_id=1fdb87f4-e451-4b8c-bb63-af845b67eca0)

Attempted: gitAndTools.svn-all-fast-export

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qk6zyvkbcqsl20xfvnkip5b9wr4v3m4r-svn-all-fast-export-1.0.11
shrinking /nix/store/qk6zyvkbcqsl20xfvnkip5b9wr4v3m4r-svn-all-fast-export-1.0.11/bin/svn-all-fast-export
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qk6zyvkbcqsl20xfvnkip5b9wr4v3m4r-svn-all-fast-export-1.0.11/bin
patching script interpreter paths in /nix/store/qk6zyvkbcqsl20xfvnkip5b9wr4v3m4r-svn-all-fast-export-1.0.11
checking for references to /tmp/nix-build-svn-all-fast-export-1.0.11.drv-0 in /nix/store/qk6zyvkbcqsl20xfvnkip5b9wr4v3m4r-svn-all-fast-export-1.0.11...
postPatchMkspecs
postPatchMkspecs
/nix/store/qk6zyvkbcqsl20xfvnkip5b9wr4v3m4r-svn-all-fast-export-1.0.11
```
