From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: 5.5.1 -> 5.6
Date: Tue, 04 Sep 2018 18:35:20 +0000
Message-ID: <46052.c418473229@nixpkgs.nixlore.dev>
In-Reply-To: <46052@nixpkgs.nixlore.dev>
References: <46052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46052#issuecomment-418473229
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46052&attempt_id=9d90a167-6d3f-435c-8cf4-a32b7a163954)

Attempted: zsh

Partial log (click to expand)
```
shrinking /nix/store/wljq37xwg7nwxz83pp8a6irlw0swgn8w-zsh-5.6/lib/zsh/5.6/zsh/pcre.so
shrinking /nix/store/wljq37xwg7nwxz83pp8a6irlw0swgn8w-zsh-5.6/lib/zsh/5.6/zsh/system.so
shrinking /nix/store/wljq37xwg7nwxz83pp8a6irlw0swgn8w-zsh-5.6/lib/zsh/5.6/zsh/compctl.so
gzipping man pages under /nix/store/wljq37xwg7nwxz83pp8a6irlw0swgn8w-zsh-5.6/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wljq37xwg7nwxz83pp8a6irlw0swgn8w-zsh-5.6/lib  /nix/store/wljq37xwg7nwxz83pp8a6irlw0swgn8w-zsh-5.6/bin
patching script interpreter paths in /nix/store/wljq37xwg7nwxz83pp8a6irlw0swgn8w-zsh-5.6
/nix/store/wljq37xwg7nwxz83pp8a6irlw0swgn8w-zsh-5.6/share/zsh/5.6/functions/harden: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/wljq37xwg7nwxz83pp8a6irlw0swgn8w-zsh-5.6...
/nix/store/wljq37xwg7nwxz83pp8a6irlw0swgn8w-zsh-5.6
```
