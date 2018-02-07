From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: set configureFlags and checkFlags at nix level, also fix cross
Date: Wed, 07 Feb 2018 02:27:59 +0000
Message-ID: <34689.c363635449@nixpkgs.nixlore.dev>
In-Reply-To: <34689@nixpkgs.nixlore.dev>
References: <34689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34689#issuecomment-363635449
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34689&attempt_id=d3ad83d6-7ab2-4b0a-b497-c8cd78c015b3)

Partial log (click to expand)
```
shrinking /nix/store/hbq6hlgr37cyldh2i6hb80ricz75n8y7-zsh-5.4.2/lib/zsh/5.4.2/zsh/deltochar.so
shrinking /nix/store/hbq6hlgr37cyldh2i6hb80ricz75n8y7-zsh-5.4.2/lib/zsh/5.4.2/zsh/zle.so
shrinking /nix/store/hbq6hlgr37cyldh2i6hb80ricz75n8y7-zsh-5.4.2/lib/zsh/5.4.2/zsh/zleparameter.so
gzipping man pages under /nix/store/hbq6hlgr37cyldh2i6hb80ricz75n8y7-zsh-5.4.2/share/man/
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/hbq6hlgr37cyldh2i6hb80ricz75n8y7-zsh-5.4.2/lib  /nix/store/hbq6hlgr37cyldh2i6hb80ricz75n8y7-zsh-5.4.2/bin 
patching script interpreter paths in /nix/store/hbq6hlgr37cyldh2i6hb80ricz75n8y7-zsh-5.4.2
/nix/store/hbq6hlgr37cyldh2i6hb80ricz75n8y7-zsh-5.4.2/share/zsh/5.4.2/functions/harden: interpreter directive changed from "/bin/sh" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-zsh-5.4.2.drv-0 in /nix/store/hbq6hlgr37cyldh2i6hb80ricz75n8y7-zsh-5.4.2...
/nix/store/hbq6hlgr37cyldh2i6hb80ricz75n8y7-zsh-5.4.2
```
