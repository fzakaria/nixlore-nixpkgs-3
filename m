From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: patch `_setxkbmap` completion script
Date: Tue, 18 Sep 2018 00:08:34 +0000
Message-ID: <46152.c422210618@nixpkgs.nixlore.dev>
In-Reply-To: <46152@nixpkgs.nixlore.dev>
References: <46152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46152#issuecomment-422210618
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46152&attempt_id=8e325051-9638-419f-830e-0a1bb823fe11)

Attempted: zsh

Partial log (click to expand)
```
shrinking /nix/store/nxjbamfxq2gw8gp352dszvnqcjs4n5qg-zsh-5.6.2/lib/zsh/5.6.2/zsh/pcre.so
shrinking /nix/store/nxjbamfxq2gw8gp352dszvnqcjs4n5qg-zsh-5.6.2/lib/zsh/5.6.2/zsh/system.so
shrinking /nix/store/nxjbamfxq2gw8gp352dszvnqcjs4n5qg-zsh-5.6.2/lib/zsh/5.6.2/zsh/compctl.so
gzipping man pages under /nix/store/nxjbamfxq2gw8gp352dszvnqcjs4n5qg-zsh-5.6.2/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nxjbamfxq2gw8gp352dszvnqcjs4n5qg-zsh-5.6.2/lib  /nix/store/nxjbamfxq2gw8gp352dszvnqcjs4n5qg-zsh-5.6.2/bin
patching script interpreter paths in /nix/store/nxjbamfxq2gw8gp352dszvnqcjs4n5qg-zsh-5.6.2
/nix/store/nxjbamfxq2gw8gp352dszvnqcjs4n5qg-zsh-5.6.2/share/zsh/5.6.2/functions/harden: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/nxjbamfxq2gw8gp352dszvnqcjs4n5qg-zsh-5.6.2...
/nix/store/nxjbamfxq2gw8gp352dszvnqcjs4n5qg-zsh-5.6.2
```
