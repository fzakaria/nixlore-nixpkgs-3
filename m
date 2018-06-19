From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-secret: 0.2.3 -> 0.2.4
Date: Tue, 19 Jun 2018 19:40:08 +0000
Message-ID: <42264.c398520398@nixpkgs.nixlore.dev>
In-Reply-To: <42264@nixpkgs.nixlore.dev>
References: <42264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42264#issuecomment-398520398
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42264&attempt_id=c5173eb7-844e-43a5-9a60-a01e4ad1a2d3)

Attempted: git-secret

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2gsg5si00916ysnngs2k8nyh1ckgbkgh-git-secret-0.2.4
gzipping man pages under /nix/store/2gsg5si00916ysnngs2k8nyh1ckgbkgh-git-secret-0.2.4/share/man/
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2gsg5si00916ysnngs2k8nyh1ckgbkgh-git-secret-0.2.4/bin
patching script interpreter paths in /nix/store/2gsg5si00916ysnngs2k8nyh1ckgbkgh-git-secret-0.2.4
/nix/store/2gsg5si00916ysnngs2k8nyh1ckgbkgh-git-secret-0.2.4/bin/.git-secret-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/23kq49wszxq7k41dqfk82q5vqwlq5sww-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/2gsg5si00916ysnngs2k8nyh1ckgbkgh-git-secret-0.2.4...
/nix/store/2gsg5si00916ysnngs2k8nyh1ckgbkgh-git-secret-0.2.4
```
