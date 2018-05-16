From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fac: 1.0.4 -> 1.1.0
Date: Wed, 16 May 2018 16:06:43 +0000
Message-ID: <40597.c389574995@nixpkgs.nixlore.dev>
In-Reply-To: <40597@nixpkgs.nixlore.dev>
References: <40597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40597#issuecomment-389574995
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40597&attempt_id=5653c509-7044-4f9d-9eb6-80192111e019)

Attempted: fac

Partial log (click to expand)
```
checking for references to /build in /nix/store/4nrbp1ggyjfr478v5hb42ycl3i4bdc1m-fac-1.1.0-bin...
cannot find section .dynamic
cannot find section .dynamic
shrinking RPATHs of ELF executables and libraries in /nix/store/50ri8x4diz7g1hchmvvjghr9lxn3fcsb-fac-1.1.0
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/50ri8x4diz7g1hchmvvjghr9lxn3fcsb-fac-1.1.0
/nix/store/50ri8x4diz7g1hchmvvjghr9lxn3fcsb-fac-1.1.0/share/go/src/github.com/mkchoi212/fac/assets/doc/convert-to-man: interpreter directive changed from "/bin/sh -e" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh -e"
/nix/store/50ri8x4diz7g1hchmvvjghr9lxn3fcsb-fac-1.1.0/share/go/src/github.com/mkchoi212/fac/fac-642a3ad/assets/doc/convert-to-man: interpreter directive changed from "/bin/sh -e" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh -e"
checking for references to /build in /nix/store/50ri8x4diz7g1hchmvvjghr9lxn3fcsb-fac-1.1.0...
/nix/store/4nrbp1ggyjfr478v5hb42ycl3i4bdc1m-fac-1.1.0-bin
```
