From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcircuit: init at 3.9.73
Date: Wed, 13 Jun 2018 11:18:55 +0000
Message-ID: <41891.c396902749@nixpkgs.nixlore.dev>
In-Reply-To: <41891@nixpkgs.nixlore.dev>
References: <41891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41891#issuecomment-396902749
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41891&attempt_id=2fdac8ee-3f49-46f6-a69d-efe49990b9c7)

Attempted: xcircuit

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/im5q62qpg2g9mmvbsbslx5n3bqpyxjsl-xcircuit-3.9.73
shrinking /nix/store/im5q62qpg2g9mmvbsbslx5n3bqpyxjsl-xcircuit-3.9.73/lib/xcircuit-3.9/xcircexec
shrinking /nix/store/im5q62qpg2g9mmvbsbslx5n3bqpyxjsl-xcircuit-3.9.73/lib/xcircuit-3.9/xcircuit.so
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/im5q62qpg2g9mmvbsbslx5n3bqpyxjsl-xcircuit-3.9.73/lib  /nix/store/im5q62qpg2g9mmvbsbslx5n3bqpyxjsl-xcircuit-3.9.73/bin
patching script interpreter paths in /nix/store/im5q62qpg2g9mmvbsbslx5n3bqpyxjsl-xcircuit-3.9.73
/nix/store/im5q62qpg2g9mmvbsbslx5n3bqpyxjsl-xcircuit-3.9.73/bin/xcircuit: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/im5q62qpg2g9mmvbsbslx5n3bqpyxjsl-xcircuit-3.9.73/lib/xcircuit-3.9/tkcon.tcl: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/im5q62qpg2g9mmvbsbslx5n3bqpyxjsl-xcircuit-3.9.73...
/nix/store/im5q62qpg2g9mmvbsbslx5n3bqpyxjsl-xcircuit-3.9.73
```
