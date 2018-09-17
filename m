From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: patch `_setxkbmap` completion script
Date: Mon, 17 Sep 2018 20:56:45 +0000
Message-ID: <46152.c422168252@nixpkgs.nixlore.dev>
In-Reply-To: <46152@nixpkgs.nixlore.dev>
References: <46152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46152#issuecomment-422168252
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46152&attempt_id=1731238f-3575-47f3-ada7-80aec332a90c)

Attempted: zsh

Partial log (click to expand)
```
shrinking /nix/store/gdpzicbsccraiqgfkcxwczc90jz44q0k-zsh-5.6.2/lib/zsh/5.6.2/zsh/pcre.so
shrinking /nix/store/gdpzicbsccraiqgfkcxwczc90jz44q0k-zsh-5.6.2/lib/zsh/5.6.2/zsh/system.so
shrinking /nix/store/gdpzicbsccraiqgfkcxwczc90jz44q0k-zsh-5.6.2/lib/zsh/5.6.2/zsh/compctl.so
gzipping man pages under /nix/store/gdpzicbsccraiqgfkcxwczc90jz44q0k-zsh-5.6.2/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gdpzicbsccraiqgfkcxwczc90jz44q0k-zsh-5.6.2/lib  /nix/store/gdpzicbsccraiqgfkcxwczc90jz44q0k-zsh-5.6.2/bin
patching script interpreter paths in /nix/store/gdpzicbsccraiqgfkcxwczc90jz44q0k-zsh-5.6.2
/nix/store/gdpzicbsccraiqgfkcxwczc90jz44q0k-zsh-5.6.2/share/zsh/5.6.2/functions/harden: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/gdpzicbsccraiqgfkcxwczc90jz44q0k-zsh-5.6.2...
/nix/store/gdpzicbsccraiqgfkcxwczc90jz44q0k-zsh-5.6.2
```
