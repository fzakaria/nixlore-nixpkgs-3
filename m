From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlas: 3.10.2 -> 3.10.3
Date: Tue, 01 May 2018 06:26:43 +0000
Message-ID: <39795.c385608644@nixpkgs.nixlore.dev>
In-Reply-To: <39795@nixpkgs.nixlore.dev>
References: <39795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39795#issuecomment-385608644
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39795&attempt_id=c63c9227-63e9-4797-b5c6-01b517d222c4)

Attempted: atlas

Partial log (click to expand)
```
mv: cannot stat 'lib/Makefile': No such file or directory
../configure: line 482: can't create lib/Makefile: nonexistent directory
../configure: line 483: can't create lib/Makefile: nonexistent directory
../configure: line 484: can't create lib/Makefile: nonexistent directory
../configure: line 485: can't create lib/Makefile: nonexistent directory
../configure: line 541: can't create lib/Makefile: nonexistent directory
DONE configure
/nix/store/8sd7p53snnl8iszbif15mkax2mivj424-stdenv-linux/setup: line 100: include/atlas_cacheedge.h: No such file or directory
builder for '/nix/store/3qll9qw0rwighh8ml0pij8wsbki1yz9l-atlas-3.10.3.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/3qll9qw0rwighh8ml0pij8wsbki1yz9l-atlas-3.10.3.drv' failed
```
