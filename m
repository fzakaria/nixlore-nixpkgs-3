From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gwyddion, ripser: fix derivation name
Date: Mon, 06 Aug 2018 23:18:38 +0000
Message-ID: <44577.c410882767@nixpkgs.nixlore.dev>
In-Reply-To: <44577@nixpkgs.nixlore.dev>
References: <44577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44577#issuecomment-410882767
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44577&attempt_id=bf9061a0-91ed-4983-a2ac-06c45c605856)

Attempted: gwyddion, ripser

Partial log (click to expand)
```
shrinking /nix/store/sflix0lsw60dfgz8q9n2w9akj2bp7bfz-gwyddion-2.48/lib/libgwyprocess2.so.0.31.0
shrinking /nix/store/sflix0lsw60dfgz8q9n2w9akj2bp7bfz-gwyddion-2.48/lib/libgwyddion2.so.0.22.1
gzipping man pages under /nix/store/sflix0lsw60dfgz8q9n2w9akj2bp7bfz-gwyddion-2.48/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sflix0lsw60dfgz8q9n2w9akj2bp7bfz-gwyddion-2.48/lib  /nix/store/sflix0lsw60dfgz8q9n2w9akj2bp7bfz-gwyddion-2.48/libexec  /nix/store/sflix0lsw60dfgz8q9n2w9akj2bp7bfz-gwyddion-2.48/bin
patching script interpreter paths in /nix/store/sflix0lsw60dfgz8q9n2w9akj2bp7bfz-gwyddion-2.48
/nix/store/sflix0lsw60dfgz8q9n2w9akj2bp7bfz-gwyddion-2.48/libexec/gwyddion/plugins/process/yellow.sh: interpreter directive changed from "/bin/sh" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/sflix0lsw60dfgz8q9n2w9akj2bp7bfz-gwyddion-2.48...
/nix/store/sflix0lsw60dfgz8q9n2w9akj2bp7bfz-gwyddion-2.48
/nix/store/w0ywgidn17qhd1kc3x4z9fvl893kpfqm-ripser-1.0
```
