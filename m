From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] SELinux libs and tools: 2.4 -> 2.7
Date: Fri, 16 Mar 2018 21:57:04 +0000
Message-ID: <36978.c373855899@nixpkgs.nixlore.dev>
In-Reply-To: <36978@nixpkgs.nixlore.dev>
References: <36978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36978#issuecomment-373855899
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36978&attempt_id=b95f4427-1380-4cbc-aeba-a665a8b5555c)

Attempted: libsepol, libselinux, libsemanage, policycoreutils, checkpolicy

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/n6lb7r5yxccgdq9z7wvp3v8pzbj3kv8w-policycoreutils-2.7/libexec  /nix/store/n6lb7r5yxccgdq9z7wvp3v8pzbj3kv8w-policycoreutils-2.7/bin  /nix/store/n6lb7r5yxccgdq9z7wvp3v8pzbj3kv8w-policycoreutils-2.7/sbin
patching script interpreter paths in /nix/store/n6lb7r5yxccgdq9z7wvp3v8pzbj3kv8w-policycoreutils-2.7
/nix/store/n6lb7r5yxccgdq9z7wvp3v8pzbj3kv8w-policycoreutils-2.7/sbin/fixfiles: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/n6lb7r5yxccgdq9z7wvp3v8pzbj3kv8w-policycoreutils-2.7...
moving /nix/store/n6lb7r5yxccgdq9z7wvp3v8pzbj3kv8w-policycoreutils-2.7/sbin/* to /nix/store/n6lb7r5yxccgdq9z7wvp3v8pzbj3kv8w-policycoreutils-2.7/bin
/nix/store/6ri8425ij5f1bjmhr0wx722dhml1ir78-libsepol-2.7
/nix/store/5gl66m6kgrpyy8i80fmbyqvsfxvj9phg-libselinux-2.7
/nix/store/0jn58hb0k4zc3jnd79pj20nbng0910jf-libsemanage-2.7
/nix/store/n6lb7r5yxccgdq9z7wvp3v8pzbj3kv8w-policycoreutils-2.7
/nix/store/3igiz2cgimbqhc2fzka0p8crv8qlmqnv-checkpolicy-2.7
```
