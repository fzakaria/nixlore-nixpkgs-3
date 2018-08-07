From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libunity: do not use alias in dependencies
Date: Tue, 07 Aug 2018 15:04:14 +0000
Message-ID: <44617.c411089142@nixpkgs.nixlore.dev>
In-Reply-To: <44617@nixpkgs.nixlore.dev>
References: <44617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44617#issuecomment-411089142
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44617&attempt_id=c3f8e382-8955-4393-a4da-7794fa657d48)

Attempted: libunity

Partial log (click to expand)
```
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4jsl34nf5104rb905p23p2haar4fdmad-libunity-7.1.4/lib  /nix/store/4jsl34nf5104rb905p23p2haar4fdmad-libunity-7.1.4/bin
patching script interpreter paths in /nix/store/4jsl34nf5104rb905p23p2haar4fdmad-libunity-7.1.4
checking for references to /build in /nix/store/4jsl34nf5104rb905p23p2haar4fdmad-libunity-7.1.4...
shrinking RPATHs of ELF executables and libraries in /nix/store/qiiv6dd224n405wvaq379ypk251az1kn-libunity-7.1.4-dev
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qiiv6dd224n405wvaq379ypk251az1kn-libunity-7.1.4-dev/lib
patching script interpreter paths in /nix/store/qiiv6dd224n405wvaq379ypk251az1kn-libunity-7.1.4-dev
checking for references to /build in /nix/store/qiiv6dd224n405wvaq379ypk251az1kn-libunity-7.1.4-dev...
/nix/store/4jsl34nf5104rb905p23p2haar4fdmad-libunity-7.1.4
```
