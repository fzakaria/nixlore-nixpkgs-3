From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: 0.0.20180519 -> 0.0.20180524
Date: Mon, 28 May 2018 12:54:38 +0000
Message-ID: <41031.c392519681@nixpkgs.nixlore.dev>
In-Reply-To: <41031@nixpkgs.nixlore.dev>
References: <41031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41031#issuecomment-392519681
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41031&attempt_id=d0aded64-a625-451b-8a7f-4835136cb6f9)

Attempted: wireguard-tools

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/c3yqn0gvbn9hrq211gh3zsrkgvm6m4l3-wireguard-tools-0.0.20180524
shrinking /nix/store/c3yqn0gvbn9hrq211gh3zsrkgvm6m4l3-wireguard-tools-0.0.20180524/bin/wg
gzipping man pages under /nix/store/c3yqn0gvbn9hrq211gh3zsrkgvm6m4l3-wireguard-tools-0.0.20180524/share/man/
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c3yqn0gvbn9hrq211gh3zsrkgvm6m4l3-wireguard-tools-0.0.20180524/lib  /nix/store/c3yqn0gvbn9hrq211gh3zsrkgvm6m4l3-wireguard-tools-0.0.20180524/bin
patching script interpreter paths in /nix/store/c3yqn0gvbn9hrq211gh3zsrkgvm6m4l3-wireguard-tools-0.0.20180524
/nix/store/c3yqn0gvbn9hrq211gh3zsrkgvm6m4l3-wireguard-tools-0.0.20180524/bin/wg-quick: interpreter directive changed from "/bin/bash" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/c3yqn0gvbn9hrq211gh3zsrkgvm6m4l3-wireguard-tools-0.0.20180524...
/nix/store/c3yqn0gvbn9hrq211gh3zsrkgvm6m4l3-wireguard-tools-0.0.20180524
```
