From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e2fsprogs: 1.43.8 -> 1.44.1
Date: Wed, 28 Mar 2018 11:06:15 +0000
Message-ID: <37988.c376848379@nixpkgs.nixlore.dev>
In-Reply-To: <37988@nixpkgs.nixlore.dev>
References: <37988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37988#issuecomment-376848379
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37988&attempt_id=cdaf441a-5ae4-4ef7-b140-1ee50653ec44)

Attempted: e2fsprogs

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/pi41i5wd8gplvkwwbaz3naz5ywxna64a-e2fsprogs-1.44.1-man
gzipping man pages under /nix/store/pi41i5wd8gplvkwwbaz3naz5ywxna64a-e2fsprogs-1.44.1-man/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/pi41i5wd8gplvkwwbaz3naz5ywxna64a-e2fsprogs-1.44.1-man
checking for references to /build in /nix/store/pi41i5wd8gplvkwwbaz3naz5ywxna64a-e2fsprogs-1.44.1-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/7dbjk0rry1wyq3l7cwab4hf4v86vjgw1-e2fsprogs-1.44.1-info
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/7dbjk0rry1wyq3l7cwab4hf4v86vjgw1-e2fsprogs-1.44.1-info
checking for references to /build in /nix/store/7dbjk0rry1wyq3l7cwab4hf4v86vjgw1-e2fsprogs-1.44.1-info...
/nix/store/kldvn09ya1rs7g578p84dksq3fniq02h-e2fsprogs-1.44.1-bin
```
