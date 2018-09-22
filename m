From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechat: Add version and meta to `buildEnv` package
Date: Sat, 22 Sep 2018 12:06:55 +0000
Message-ID: <47164.c423739632@nixpkgs.nixlore.dev>
In-Reply-To: <47164@nixpkgs.nixlore.dev>
References: <47164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47164#issuecomment-423739632
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47164&attempt_id=49cc5855-1d53-433c-bc5d-6221811032d6)

Attempted: weechat

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/9b09ymwjgg2jrgx4r6yvhylvyzi7fll3-weechat-2.2-lua
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/cx7ji5mnarbmrd9qm1navashv3c3lbzd-weechat-2.2-python/lib
patching script interpreter paths in /nix/store/cx7ji5mnarbmrd9qm1navashv3c3lbzd-weechat-2.2-python
building '/nix/store/z9zi7k78xwx2n0pzb9qhg42pcjzlryyl-weechat-plugins.drv'...
building '/nix/store/3d5fjddpysjs5sjj91k61g27n2j9xxgz-weechat-headless.drv'...
building '/nix/store/jqawwvzqxf863wkr7vqfai10zi4qbpjb-weechat.drv'...
building '/nix/store/k6cdggrwkhm5yx4sszkfk13bj1yzsciv-weechat-bin-env-2.2.drv'...
created 2 symlinks in user environment
/nix/store/isxmw84qf3kw8kzfzn1lcn6i5r9rqj0b-weechat-bin-env-2.2
```
