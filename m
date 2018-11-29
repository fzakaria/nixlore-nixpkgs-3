From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.math-classes: 1.0.7 -> 8.8.1
Date: Thu, 29 Nov 2018 12:36:51 +0000
Message-ID: <51222.c442818458@nixpkgs.nixlore.dev>
In-Reply-To: <51222@nixpkgs.nixlore.dev>
References: <51222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51222#issuecomment-442818458
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51222&attempt_id=4e9fe4d8-6798-4177-9272-e6d52485e1cf)

Attempted: coqPackages.math-classes

Partial log (click to expand)
```
make[2]: Entering directory '/build/source'
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sxnqfbcm5slngrbnjr28kbh98bjb5hqp-coq8.8-math-classes-8.8.1
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sxnqfbcm5slngrbnjr28kbh98bjb5hqp-coq8.8-math-classes-8.8.1/lib
patching script interpreter paths in /nix/store/sxnqfbcm5slngrbnjr28kbh98bjb5hqp-coq8.8-math-classes-8.8.1
checking for references to /build in /nix/store/sxnqfbcm5slngrbnjr28kbh98bjb5hqp-coq8.8-math-classes-8.8.1...
/nix/store/sxnqfbcm5slngrbnjr28kbh98bjb5hqp-coq8.8-math-classes-8.8.1
```
