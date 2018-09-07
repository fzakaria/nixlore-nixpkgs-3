From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: 1.4.7 -> 1.4.10
Date: Fri, 07 Sep 2018 15:35:08 +0000
Message-ID: <46319.c419478303@nixpkgs.nixlore.dev>
In-Reply-To: <46319@nixpkgs.nixlore.dev>
References: <46319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46319#issuecomment-419478303
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46319&attempt_id=c6e702c9-35c0-4aa9-9844-d8c8b55b1061)

Attempted: maxima

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/yffy7kmww7ilcw8mkyx1yyyl8v9mwmqg-maxima-5.41.0
gzipping man pages under /nix/store/yffy7kmww7ilcw8mkyx1yyyl8v9mwmqg-maxima-5.41.0/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yffy7kmww7ilcw8mkyx1yyyl8v9mwmqg-maxima-5.41.0/lib  /nix/store/yffy7kmww7ilcw8mkyx1yyyl8v9mwmqg-maxima-5.41.0/libexec  /nix/store/yffy7kmww7ilcw8mkyx1yyyl8v9mwmqg-maxima-5.41.0/bin
patching script interpreter paths in /nix/store/yffy7kmww7ilcw8mkyx1yyyl8v9mwmqg-maxima-5.41.0
/nix/store/yffy7kmww7ilcw8mkyx1yyyl8v9mwmqg-maxima-5.41.0/libexec/maxima/5.41.0/mgnuplot: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/yffy7kmww7ilcw8mkyx1yyyl8v9mwmqg-maxima-5.41.0/bin/.rmaxima-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/yffy7kmww7ilcw8mkyx1yyyl8v9mwmqg-maxima-5.41.0/bin/.xmaxima-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/yffy7kmww7ilcw8mkyx1yyyl8v9mwmqg-maxima-5.41.0/bin/.maxima-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/yffy7kmww7ilcw8mkyx1yyyl8v9mwmqg-maxima-5.41.0...
```
