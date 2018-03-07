From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-sizer: init at 1.0.0
Date: Wed, 07 Mar 2018 14:39:17 +0000
Message-ID: <36419.c371158723@nixpkgs.nixlore.dev>
In-Reply-To: <36419@nixpkgs.nixlore.dev>
References: <36419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36419#issuecomment-371158723
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36419&attempt_id=50d579bc-e342-4c1e-a596-c8fba357fa7c)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/ckrwwxdykkzdp3qjvw4g1hl3988aaqbx-git-sizer-1.0.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/ckrwwxdykkzdp3qjvw4g1hl3988aaqbx-git-sizer-1.0.0
/nix/store/ckrwwxdykkzdp3qjvw4g1hl3988aaqbx-git-sizer-1.0.0/share/go/src/github.com/github/git-sizer/script/install-vendored-go: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/ckrwwxdykkzdp3qjvw4g1hl3988aaqbx-git-sizer-1.0.0/share/go/src/github.com/github/git-sizer/script/go: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/ckrwwxdykkzdp3qjvw4g1hl3988aaqbx-git-sizer-1.0.0/share/go/src/github.com/github/git-sizer/script/bootstrap: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/ckrwwxdykkzdp3qjvw4g1hl3988aaqbx-git-sizer-1.0.0/share/go/src/github.com/github/git-sizer/script/build: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/ckrwwxdykkzdp3qjvw4g1hl3988aaqbx-git-sizer-1.0.0/share/go/src/github.com/github/git-sizer/script/cibuild: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-git-sizer-1.0.0.drv-0 in /nix/store/ckrwwxdykkzdp3qjvw4g1hl3988aaqbx-git-sizer-1.0.0...
/nix/store/m1v0lgmpxgpd2j7bi3x87vd10kig1p18-git-sizer-1.0.0-bin
```
