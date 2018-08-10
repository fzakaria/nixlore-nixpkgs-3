From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memo : 0.5 -> 0.6
Date: Fri, 10 Aug 2018 07:01:08 +0000
Message-ID: <44853.c411994302@nixpkgs.nixlore.dev>
In-Reply-To: <44853@nixpkgs.nixlore.dev>
References: <44853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44853#issuecomment-411994302
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44853&attempt_id=7f17c697-d4b4-4b26-968a-5c920b3b6812)

Attempted: memo

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q9hv27bx6v2zww08fzgnpwi7yc66qvkx-memo-0.6
gzipping man pages under /nix/store/q9hv27bx6v2zww08fzgnpwi7yc66qvkx-memo-0.6/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q9hv27bx6v2zww08fzgnpwi7yc66qvkx-memo-0.6/bin
patching script interpreter paths in /nix/store/q9hv27bx6v2zww08fzgnpwi7yc66qvkx-memo-0.6
/nix/store/q9hv27bx6v2zww08fzgnpwi7yc66qvkx-memo-0.6/bin/memo: interpreter directive changed from "/bin/bash" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/q9hv27bx6v2zww08fzgnpwi7yc66qvkx-memo-0.6...
/nix/store/q9hv27bx6v2zww08fzgnpwi7yc66qvkx-memo-0.6
```
