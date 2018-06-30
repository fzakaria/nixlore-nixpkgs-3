From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antibody: 3.5.0 -> 3.5.1
Date: Sat, 30 Jun 2018 17:05:03 +0000
Message-ID: <42818.c401553670@nixpkgs.nixlore.dev>
In-Reply-To: <42818@nixpkgs.nixlore.dev>
References: <42818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42818#issuecomment-401553670
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42818&attempt_id=43d15601-75b6-4648-8b2b-1e5941fd5fba)

Attempted: antibody

Partial log (click to expand)
```
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pw6w9bdv9xrx6k08n2n5q9ayxh92nql3-antibody-3.5.1-bin/bin
patching script interpreter paths in /nix/store/pw6w9bdv9xrx6k08n2n5q9ayxh92nql3-antibody-3.5.1-bin
checking for references to /build in /nix/store/pw6w9bdv9xrx6k08n2n5q9ayxh92nql3-antibody-3.5.1-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/91dxva27zmwn1klcmjcmnhzrvywc0w53-antibody-3.5.1
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/91dxva27zmwn1klcmjcmnhzrvywc0w53-antibody-3.5.1
/nix/store/91dxva27zmwn1klcmjcmnhzrvywc0w53-antibody-3.5.1/share/go/src/github.com/getantibody/antibody/scripts/profiling/work.sh: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/91dxva27zmwn1klcmjcmnhzrvywc0w53-antibody-3.5.1...
/nix/store/pw6w9bdv9xrx6k08n2n5q9ayxh92nql3-antibody-3.5.1-bin
```
