From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gflags: fix build on case-insensitive filesystems
Date: Sat, 31 Mar 2018 09:48:58 +0000
Message-ID: <38157.c377680969@nixpkgs.nixlore.dev>
In-Reply-To: <38157@nixpkgs.nixlore.dev>
References: <38157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38157#issuecomment-377680969
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38157&attempt_id=b74f2a24-a2f6-4839-9e06-5bada2ab07ca)

Attempted: gflags

Partial log (click to expand)
```
-- Installing: /nix/store/ycgmwjyysv01a0lg9livxdjvrc7j237s-gflags-2.2.1/lib/cmake/gflags/gflags-targets.cmake
-- Installing: /nix/store/ycgmwjyysv01a0lg9livxdjvrc7j237s-gflags-2.2.1/lib/cmake/gflags/gflags-targets-release.cmake
-- Installing: /nix/store/ycgmwjyysv01a0lg9livxdjvrc7j237s-gflags-2.2.1/bin/gflags_completions.sh
-- Installing: /nix/store/ycgmwjyysv01a0lg9livxdjvrc7j237s-gflags-2.2.1/lib/pkgconfig/gflags.pc
post-installation fixup
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ycgmwjyysv01a0lg9livxdjvrc7j237s-gflags-2.2.1/lib  /nix/store/ycgmwjyysv01a0lg9livxdjvrc7j237s-gflags-2.2.1/bin
patching script interpreter paths in /nix/store/ycgmwjyysv01a0lg9livxdjvrc7j237s-gflags-2.2.1
/nix/store/ycgmwjyysv01a0lg9livxdjvrc7j237s-gflags-2.2.1/bin/gflags_completions.sh: interpreter directive changed from "/bin/bash" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/bash"
/nix/store/ycgmwjyysv01a0lg9livxdjvrc7j237s-gflags-2.2.1
```
