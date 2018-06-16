From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ycmd: 2017-11-05 -> 2018-06-14
Date: Sat, 16 Jun 2018 00:08:55 +0000
Message-ID: <42080.c397770894@nixpkgs.nixlore.dev>
In-Reply-To: <42080@nixpkgs.nixlore.dev>
References: <42080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42080#issuecomment-397770894
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42080&attempt_id=4f607ee0-a444-4323-a653-126ee8eb5cdf)

Attempted: ycmd

Partial log (click to expand)
```
/nix/store/f3jsw840x20wfnddysb9vc0f781k3ca3-gocode-20170903-c7fddb3/share/go/src/github.com/nsf/gocode/debian/rules: interpreter directive changed from "/usr/bin/make -f" to "/nix/store/3xrsm93wjp9zgc2yprba4g3x1wfr69v6-gnumake-4.2.1/bin/make -f"
/nix/store/f3jsw840x20wfnddysb9vc0f781k3ca3-gocode-20170903-c7fddb3/share/go/src/github.com/nsf/gocode/nvim/pathogen_update.sh: interpreter directive changed from "/bin/sh" to "/nix/store/23kq49wszxq7k41dqfk82q5vqwlq5sww-bash-4.4-p19/bin/sh"
/nix/store/f3jsw840x20wfnddysb9vc0f781k3ca3-gocode-20170903-c7fddb3/share/go/src/github.com/nsf/gocode/nvim/symlink.sh: interpreter directive changed from "/bin/sh" to "/nix/store/23kq49wszxq7k41dqfk82q5vqwlq5sww-bash-4.4-p19/bin/sh"
/nix/store/f3jsw840x20wfnddysb9vc0f781k3ca3-gocode-20170903-c7fddb3/share/go/src/github.com/nsf/gocode/nvim/update.sh: interpreter directive changed from "/bin/sh" to "/nix/store/23kq49wszxq7k41dqfk82q5vqwlq5sww-bash-4.4-p19/bin/sh"
/nix/store/f3jsw840x20wfnddysb9vc0f781k3ca3-gocode-20170903-c7fddb3/share/go/src/github.com/nsf/gocode/vim/pathogen_update.sh: interpreter directive changed from "/bin/sh" to "/nix/store/23kq49wszxq7k41dqfk82q5vqwlq5sww-bash-4.4-p19/bin/sh"
/nix/store/f3jsw840x20wfnddysb9vc0f781k3ca3-gocode-20170903-c7fddb3/share/go/src/github.com/nsf/gocode/vim/symlink.sh: interpreter directive changed from "/bin/sh" to "/nix/store/23kq49wszxq7k41dqfk82q5vqwlq5sww-bash-4.4-p19/bin/sh"
/nix/store/f3jsw840x20wfnddysb9vc0f781k3ca3-gocode-20170903-c7fddb3/share/go/src/github.com/nsf/gocode/vim/update.sh: interpreter directive changed from "/bin/sh" to "/nix/store/23kq49wszxq7k41dqfk82q5vqwlq5sww-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/f3jsw840x20wfnddysb9vc0f781k3ca3-gocode-20170903-c7fddb3...
cannot build derivation '/nix/store/p1cpjj2wb3lq20ldbsi3b8iqh7qk8vji-ycmd-2018-06-14.drv': 1 dependencies couldn't be built
error: build of '/nix/store/p1cpjj2wb3lq20ldbsi3b8iqh7qk8vji-ycmd-2018-06-14.drv' failed
```
