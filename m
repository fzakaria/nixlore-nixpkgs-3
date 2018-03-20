From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] todolist: init at 0.8
Date: Tue, 20 Mar 2018 22:00:12 +0000
Message-ID: <37463.c374771843@nixpkgs.nixlore.dev>
In-Reply-To: <37463@nixpkgs.nixlore.dev>
References: <37463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37463#issuecomment-374771843
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37463&attempt_id=cece65b2-fb11-4348-8798-cb311294d75c)

Attempted: todolist

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/yjbdkd5wpknn03w8rb3hihim9jj1kizd-todolist-0.8-bin/bin
patching script interpreter paths in /nix/store/yjbdkd5wpknn03w8rb3hihim9jj1kizd-todolist-0.8-bin
checking for references to /build in /nix/store/yjbdkd5wpknn03w8rb3hihim9jj1kizd-todolist-0.8-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/5gfw6vyxr7ff9148n671vk0l8k5ii0pj-todolist-0.8
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/5gfw6vyxr7ff9148n671vk0l8k5ii0pj-todolist-0.8
/nix/store/5gfw6vyxr7ff9148n671vk0l8k5ii0pj-todolist-0.8/share/go/src/github.com/gammons/todolist/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/5gfw6vyxr7ff9148n671vk0l8k5ii0pj-todolist-0.8/share/go/src/github.com/gammons/todolist/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/5gfw6vyxr7ff9148n671vk0l8k5ii0pj-todolist-0.8...
/nix/store/yjbdkd5wpknn03w8rb3hihim9jj1kizd-todolist-0.8-bin
```
