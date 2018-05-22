From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-tools: clean up, wrap w/ wireguard-go on Darwin
Date: Tue, 22 May 2018 01:42:02 +0000
Message-ID: <40907.c390836032@nixpkgs.nixlore.dev>
In-Reply-To: <40907@nixpkgs.nixlore.dev>
References: <40907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40907#issuecomment-390836032
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40907&attempt_id=381c95bd-6bdc-48ab-9fc6-f61edb9e0425)

Attempted: wireguard-tools

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qgxxi2q4lh2md0nljml7nb95j4v92lp1-wireguard-tools-0.0.20180519
shrinking /nix/store/qgxxi2q4lh2md0nljml7nb95j4v92lp1-wireguard-tools-0.0.20180519/bin/wg
gzipping man pages under /nix/store/qgxxi2q4lh2md0nljml7nb95j4v92lp1-wireguard-tools-0.0.20180519/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qgxxi2q4lh2md0nljml7nb95j4v92lp1-wireguard-tools-0.0.20180519/lib  /nix/store/qgxxi2q4lh2md0nljml7nb95j4v92lp1-wireguard-tools-0.0.20180519/bin
patching script interpreter paths in /nix/store/qgxxi2q4lh2md0nljml7nb95j4v92lp1-wireguard-tools-0.0.20180519
/nix/store/qgxxi2q4lh2md0nljml7nb95j4v92lp1-wireguard-tools-0.0.20180519/bin/wg-quick: interpreter directive changed from "/bin/bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/qgxxi2q4lh2md0nljml7nb95j4v92lp1-wireguard-tools-0.0.20180519...
/nix/store/qgxxi2q4lh2md0nljml7nb95j4v92lp1-wireguard-tools-0.0.20180519
```
