From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pmd: 6.8.0 -> 6.9.0
Date: Fri, 09 Nov 2018 12:25:00 +0000
Message-ID: <50015.c437344851@nixpkgs.nixlore.dev>
In-Reply-To: <50015@nixpkgs.nixlore.dev>
References: <50015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50015#issuecomment-437344851
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50015&attempt_id=4c460f43-d631-4a96-b52d-3e04b544c32b)

Attempted: pmd

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/n2zqq5jzdp7l64nhna8bs1q32jpnm99j-pmd-6.9.0/lib  /nix/store/n2zqq5jzdp7l64nhna8bs1q32jpnm99j-pmd-6.9.0/bin
patching script interpreter paths in /nix/store/n2zqq5jzdp7l64nhna8bs1q32jpnm99j-pmd-6.9.0
/nix/store/n2zqq5jzdp7l64nhna8bs1q32jpnm99j-pmd-6.9.0/bin/run.sh: interpreter directive changed from "/bin/bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
/nix/store/n2zqq5jzdp7l64nhna8bs1q32jpnm99j-pmd-6.9.0
```
