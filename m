From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromedriver: 2.39 -> 2.40
Date: Thu, 14 Jun 2018 21:04:48 +0000
Message-ID: <42042.c397437960@nixpkgs.nixlore.dev>
In-Reply-To: <42042@nixpkgs.nixlore.dev>
References: <42042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42042#issuecomment-397437960
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42042&attempt_id=159de75e-a67c-462a-bbd4-21950c87b5c4)

Attempted: chromedriver

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/b62dsg9dibywkpx8yzfm08dbcdfh9i60-chromedriver-2.40
shrinking /nix/store/b62dsg9dibywkpx8yzfm08dbcdfh9i60-chromedriver-2.40/bin/.chromedriver-wrapped
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b62dsg9dibywkpx8yzfm08dbcdfh9i60-chromedriver-2.40/bin
patching script interpreter paths in /nix/store/b62dsg9dibywkpx8yzfm08dbcdfh9i60-chromedriver-2.40
checking for references to /build in /nix/store/b62dsg9dibywkpx8yzfm08dbcdfh9i60-chromedriver-2.40...
/nix/store/b62dsg9dibywkpx8yzfm08dbcdfh9i60-chromedriver-2.40
```
