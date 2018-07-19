From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipenv: 2018.5.18 -> 2018.7.1
Date: Thu, 19 Jul 2018 17:53:48 +0000
Message-ID: <43823.c406361676@nixpkgs.nixlore.dev>
In-Reply-To: <43823@nixpkgs.nixlore.dev>
References: <43823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43823#issuecomment-406361676
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43823&attempt_id=2f962856-42ab-493e-b299-63a8160031af)

Attempted: pipenv

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/difzsdra754kgccpwwnhyad2jdsqdy41-pipenv-2018.7.1
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/difzsdra754kgccpwwnhyad2jdsqdy41-pipenv-2018.7.1/lib  /nix/store/difzsdra754kgccpwwnhyad2jdsqdy41-pipenv-2018.7.1/bin
patching script interpreter paths in /nix/store/difzsdra754kgccpwwnhyad2jdsqdy41-pipenv-2018.7.1
checking for references to /build in /nix/store/difzsdra754kgccpwwnhyad2jdsqdy41-pipenv-2018.7.1...
wrapping `/nix/store/difzsdra754kgccpwwnhyad2jdsqdy41-pipenv-2018.7.1/bin/pewtwo'...
wrapping `/nix/store/difzsdra754kgccpwwnhyad2jdsqdy41-pipenv-2018.7.1/bin/pipenv-resolver'...
wrapping `/nix/store/difzsdra754kgccpwwnhyad2jdsqdy41-pipenv-2018.7.1/bin/pipenv'...
/nix/store/difzsdra754kgccpwwnhyad2jdsqdy41-pipenv-2018.7.1
```
