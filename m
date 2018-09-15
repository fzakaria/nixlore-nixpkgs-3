From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: 5.6.1 -> 5.6.2
Date: Sat, 15 Sep 2018 05:26:30 +0000
Message-ID: <46683.c421532490@nixpkgs.nixlore.dev>
In-Reply-To: <46683@nixpkgs.nixlore.dev>
References: <46683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46683#issuecomment-421532490
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46683&attempt_id=af956b51-91b7-464c-9e45-86be3465af8f)

Attempted: zsh

Partial log (click to expand)
```
shrinking /nix/store/ia8kkrzlmqy91wc3vpzj5x2vw1hyr8dd-zsh-5.6.2/lib/zsh/5.6.2/zsh/pcre.so
shrinking /nix/store/ia8kkrzlmqy91wc3vpzj5x2vw1hyr8dd-zsh-5.6.2/lib/zsh/5.6.2/zsh/system.so
shrinking /nix/store/ia8kkrzlmqy91wc3vpzj5x2vw1hyr8dd-zsh-5.6.2/lib/zsh/5.6.2/zsh/compctl.so
gzipping man pages under /nix/store/ia8kkrzlmqy91wc3vpzj5x2vw1hyr8dd-zsh-5.6.2/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ia8kkrzlmqy91wc3vpzj5x2vw1hyr8dd-zsh-5.6.2/lib  /nix/store/ia8kkrzlmqy91wc3vpzj5x2vw1hyr8dd-zsh-5.6.2/bin
patching script interpreter paths in /nix/store/ia8kkrzlmqy91wc3vpzj5x2vw1hyr8dd-zsh-5.6.2
/nix/store/ia8kkrzlmqy91wc3vpzj5x2vw1hyr8dd-zsh-5.6.2/share/zsh/5.6.2/functions/harden: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/ia8kkrzlmqy91wc3vpzj5x2vw1hyr8dd-zsh-5.6.2...
/nix/store/ia8kkrzlmqy91wc3vpzj5x2vw1hyr8dd-zsh-5.6.2
```
