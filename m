From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clex: 4.6.patch6 -> 4.6.patch9
Date: Tue, 19 Jun 2018 21:54:46 +0000
Message-ID: <42278.c398558908@nixpkgs.nixlore.dev>
In-Reply-To: <42278@nixpkgs.nixlore.dev>
References: <42278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42278#issuecomment-398558908
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42278&attempt_id=8ddf0ffa-2ca1-434c-85c9-52e9d8e77ba1)

Attempted: clex

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/rsm8v5zi35zw6226576lslhh4vcq9n09-clex-4.6.patch9
shrinking /nix/store/rsm8v5zi35zw6226576lslhh4vcq9n09-clex-4.6.patch9/bin/kbd-test
shrinking /nix/store/rsm8v5zi35zw6226576lslhh4vcq9n09-clex-4.6.patch9/bin/clex
gzipping man pages under /nix/store/rsm8v5zi35zw6226576lslhh4vcq9n09-clex-4.6.patch9/share/man/
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rsm8v5zi35zw6226576lslhh4vcq9n09-clex-4.6.patch9/bin
patching script interpreter paths in /nix/store/rsm8v5zi35zw6226576lslhh4vcq9n09-clex-4.6.patch9
/nix/store/rsm8v5zi35zw6226576lslhh4vcq9n09-clex-4.6.patch9/bin/cfg-clex: interpreter directive changed from "/bin/sh" to "/nix/store/23kq49wszxq7k41dqfk82q5vqwlq5sww-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/rsm8v5zi35zw6226576lslhh4vcq9n09-clex-4.6.patch9...
/nix/store/rsm8v5zi35zw6226576lslhh4vcq9n09-clex-4.6.patch9
```
