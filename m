From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: set configureFlags and checkFlags at nix level, also fix cross
Date: Wed, 07 Feb 2018 02:28:08 +0000
Message-ID: <34689.c363635481@nixpkgs.nixlore.dev>
In-Reply-To: <34689@nixpkgs.nixlore.dev>
References: <34689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34689#issuecomment-363635481
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34689&attempt_id=48e31197-6d3b-4237-8822-b82b42734544)

Partial log (click to expand)
```
fi
mkdir -m 755 -p -- /nix/store/0sgwx4figz4fq36pcd2k69ff94lp1icc-zsh-5.4.2/share/zsh/5.4.2/help
make[1]: Leaving directory '/private/tmp/nix-build-zsh-5.4.2.drv-0/zsh-5.4.2/Doc'
post-installation fixup
gzipping man pages under /nix/store/0sgwx4figz4fq36pcd2k69ff94lp1icc-zsh-5.4.2/share/man/
strip is /nix/store/5a88zk3jgimdmzg8rfhvm93kxib3njf9-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/0sgwx4figz4fq36pcd2k69ff94lp1icc-zsh-5.4.2/lib  /nix/store/0sgwx4figz4fq36pcd2k69ff94lp1icc-zsh-5.4.2/bin
patching script interpreter paths in /nix/store/0sgwx4figz4fq36pcd2k69ff94lp1icc-zsh-5.4.2
/nix/store/0sgwx4figz4fq36pcd2k69ff94lp1icc-zsh-5.4.2/share/zsh/5.4.2/functions/harden: interpreter directive changed from "/bin/sh" to "/nix/store/s8mff1kmnc63b21ybdid2ni0fw7mzy7r-bash-4.4-p12/bin/sh"
/nix/store/0sgwx4figz4fq36pcd2k69ff94lp1icc-zsh-5.4.2
```
