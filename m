From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: 5.6 -> 5.6.1
Date: Mon, 10 Sep 2018 21:14:23 +0000
Message-ID: <46499.c420063388@nixpkgs.nixlore.dev>
In-Reply-To: <46499@nixpkgs.nixlore.dev>
References: <46499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46499#issuecomment-420063388
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46499&attempt_id=ab27cdd5-4bc0-47c7-8353-ea417c268f27)

Attempted: zsh

Partial log (click to expand)
```
fi
mkdir -m 755 -p -- /nix/store/n6q8wv0650izfpwyyv8r6f1msmghm1f9-zsh-5.6.1/share/zsh/5.6.1/help
make[1]: Leaving directory '/private/tmp/nix-build-zsh-5.6.1.drv-0/zsh-5.6.1/Doc'
post-installation fixup
gzipping man pages under /nix/store/n6q8wv0650izfpwyyv8r6f1msmghm1f9-zsh-5.6.1/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/n6q8wv0650izfpwyyv8r6f1msmghm1f9-zsh-5.6.1/lib  /nix/store/n6q8wv0650izfpwyyv8r6f1msmghm1f9-zsh-5.6.1/bin
patching script interpreter paths in /nix/store/n6q8wv0650izfpwyyv8r6f1msmghm1f9-zsh-5.6.1
/nix/store/n6q8wv0650izfpwyyv8r6f1msmghm1f9-zsh-5.6.1/share/zsh/5.6.1/functions/harden: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/n6q8wv0650izfpwyyv8r6f1msmghm1f9-zsh-5.6.1
```
