From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] run-scaled: init at 2018-06-03
Date: Fri, 03 Aug 2018 15:08:37 +0000
Message-ID: <44385.c410283312@nixpkgs.nixlore.dev>
In-Reply-To: <44385@nixpkgs.nixlore.dev>
References: <44385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44385#issuecomment-410283312
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44385&attempt_id=e0230b8b-f8d1-430d-9622-5b3be60abb85)

Attempted: run-scaled

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4ny68jh56qbbqx0qs6l2pmby1ih013is-run-scaled-git-2018-06-03
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4ny68jh56qbbqx0qs6l2pmby1ih013is-run-scaled-git-2018-06-03/bin
patching script interpreter paths in /nix/store/4ny68jh56qbbqx0qs6l2pmby1ih013is-run-scaled-git-2018-06-03
/nix/store/4ny68jh56qbbqx0qs6l2pmby1ih013is-run-scaled-git-2018-06-03/bin/.run_scaled-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/4ny68jh56qbbqx0qs6l2pmby1ih013is-run-scaled-git-2018-06-03...
/nix/store/4ny68jh56qbbqx0qs6l2pmby1ih013is-run-scaled-git-2018-06-03
```
