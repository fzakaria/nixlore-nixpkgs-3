From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snakemake: init at 5.2.2
Date: Sun, 02 Sep 2018 14:51:34 +0000
Message-ID: <45730.c417936155@nixpkgs.nixlore.dev>
In-Reply-To: <45730@nixpkgs.nixlore.dev>
References: <45730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45730#issuecomment-417936155
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45730&attempt_id=186b3032-79b5-4cb3-9228-fd534dab1952)

Attempted: snakemake

Partial log (click to expand)
```
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed snakemake-5.2.2
/private/tmp/nix-build-python3.6-snakemake-5.2.2.drv-0/snakemake-5.2.2
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/srg5zq3qlcvyf3viz6bjp4fwl6a1yvbk-python3.6-snakemake-5.2.2/lib  /nix/store/srg5zq3qlcvyf3viz6bjp4fwl6a1yvbk-python3.6-snakemake-5.2.2/bin
patching script interpreter paths in /nix/store/srg5zq3qlcvyf3viz6bjp4fwl6a1yvbk-python3.6-snakemake-5.2.2
wrapping `/nix/store/srg5zq3qlcvyf3viz6bjp4fwl6a1yvbk-python3.6-snakemake-5.2.2/bin/snakemake'...
wrapping `/nix/store/srg5zq3qlcvyf3viz6bjp4fwl6a1yvbk-python3.6-snakemake-5.2.2/bin/snakemake-bash-completion'...
/nix/store/srg5zq3qlcvyf3viz6bjp4fwl6a1yvbk-python3.6-snakemake-5.2.2
```
