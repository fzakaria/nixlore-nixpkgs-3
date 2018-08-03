From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] run-scaled: init at 2018-06-03
Date: Fri, 03 Aug 2018 15:07:57 +0000
Message-ID: <44385.c410283098@nixpkgs.nixlore.dev>
In-Reply-To: <44385@nixpkgs.nixlore.dev>
References: <44385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44385#issuecomment-410283098
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44385&attempt_id=e65a4aa4-4e72-4fea-82cc-f3d2b82a5253)

Attempted: run-scaled

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qlvpibhf1qjnxlla01fn09nwi7np6620-run-scaled-git-2018-06-03
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qlvpibhf1qjnxlla01fn09nwi7np6620-run-scaled-git-2018-06-03/bin
patching script interpreter paths in /nix/store/qlvpibhf1qjnxlla01fn09nwi7np6620-run-scaled-git-2018-06-03
/nix/store/qlvpibhf1qjnxlla01fn09nwi7np6620-run-scaled-git-2018-06-03/bin/.run_scaled-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/qlvpibhf1qjnxlla01fn09nwi7np6620-run-scaled-git-2018-06-03...
/nix/store/qlvpibhf1qjnxlla01fn09nwi7np6620-run-scaled-git-2018-06-03
```
