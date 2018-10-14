From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.nvchecker: init at 1.1
Date: Sun, 14 Oct 2018 18:56:02 +0000
Message-ID: <48429.c429652112@nixpkgs.nixlore.dev>
In-Reply-To: <48429@nixpkgs.nixlore.dev>
References: <48429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48429#issuecomment-429652112
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48429&attempt_id=1dce5ae6-2c4b-4e25-a34c-b9ebf6e7e1da)

Attempted: python3Packages.nvchecker

Partial log (click to expand)
```
Successfully installed nvchecker-1.1
/private/tmp/nix-build-python3.6-nvchecker-1.1.drv-0/nvchecker-1.1
post-installation fixup
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/8yg6xyrdj8l677jgzdchz68r9p8scfhy-python3.6-nvchecker-1.1/lib  /nix/store/8yg6xyrdj8l677jgzdchz68r9p8scfhy-python3.6-nvchecker-1.1/bin
patching script interpreter paths in /nix/store/8yg6xyrdj8l677jgzdchz68r9p8scfhy-python3.6-nvchecker-1.1
wrapping `/nix/store/8yg6xyrdj8l677jgzdchz68r9p8scfhy-python3.6-nvchecker-1.1/bin/nvchecker'...
wrapping `/nix/store/8yg6xyrdj8l677jgzdchz68r9p8scfhy-python3.6-nvchecker-1.1/bin/nvcmp'...
wrapping `/nix/store/8yg6xyrdj8l677jgzdchz68r9p8scfhy-python3.6-nvchecker-1.1/bin/nvtake'...
/nix/store/8yg6xyrdj8l677jgzdchz68r9p8scfhy-python3.6-nvchecker-1.1
```
