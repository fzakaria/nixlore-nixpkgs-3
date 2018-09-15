From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: 5.6.1 -> 5.6.2
Date: Sat, 15 Sep 2018 05:29:17 +0000
Message-ID: <46683.c421532621@nixpkgs.nixlore.dev>
In-Reply-To: <46683@nixpkgs.nixlore.dev>
References: <46683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46683#issuecomment-421532621
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46683&attempt_id=69d89c3a-8bb1-46da-8780-27a5d4f51232)

Attempted: zsh

Partial log (click to expand)
```
fi
mkdir -m 755 -p -- /nix/store/fdqzr36p265yv0s47zs713z1zbdyimjw-zsh-5.6.2/share/zsh/5.6.2/help
make[1]: Leaving directory '/private/tmp/nix-build-zsh-5.6.2.drv-0/zsh-5.6.2/Doc'
post-installation fixup
gzipping man pages under /nix/store/fdqzr36p265yv0s47zs713z1zbdyimjw-zsh-5.6.2/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/fdqzr36p265yv0s47zs713z1zbdyimjw-zsh-5.6.2/lib  /nix/store/fdqzr36p265yv0s47zs713z1zbdyimjw-zsh-5.6.2/bin
patching script interpreter paths in /nix/store/fdqzr36p265yv0s47zs713z1zbdyimjw-zsh-5.6.2
/nix/store/fdqzr36p265yv0s47zs713z1zbdyimjw-zsh-5.6.2/share/zsh/5.6.2/functions/harden: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/fdqzr36p265yv0s47zs713z1zbdyimjw-zsh-5.6.2
```
