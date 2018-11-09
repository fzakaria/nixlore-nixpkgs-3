From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pmd: 6.8.0 -> 6.9.0
Date: Fri, 09 Nov 2018 12:24:46 +0000
Message-ID: <50015.c437344810@nixpkgs.nixlore.dev>
In-Reply-To: <50015@nixpkgs.nixlore.dev>
References: <50015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50015#issuecomment-437344810
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50015&attempt_id=cf13ff4f-22a0-420f-bf42-6965ee81e641)

Attempted: pmd

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xam9wrkffzxjisz2l842qn51v4mx7gaw-pmd-6.9.0
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xam9wrkffzxjisz2l842qn51v4mx7gaw-pmd-6.9.0/lib  /nix/store/xam9wrkffzxjisz2l842qn51v4mx7gaw-pmd-6.9.0/bin
patching script interpreter paths in /nix/store/xam9wrkffzxjisz2l842qn51v4mx7gaw-pmd-6.9.0
/nix/store/xam9wrkffzxjisz2l842qn51v4mx7gaw-pmd-6.9.0/bin/run.sh: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/xam9wrkffzxjisz2l842qn51v4mx7gaw-pmd-6.9.0...
/nix/store/xam9wrkffzxjisz2l842qn51v4mx7gaw-pmd-6.9.0
```
