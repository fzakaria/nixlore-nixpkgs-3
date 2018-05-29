From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket: use proper uname, allow for unix sockets
Date: Tue, 29 May 2018 19:34:31 +0000
Message-ID: <41219.c392914363@nixpkgs.nixlore.dev>
In-Reply-To: <41219@nixpkgs.nixlore.dev>
References: <41219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41219#issuecomment-392914363
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41219&attempt_id=c59c5cd2-ee77-4406-b57f-e7933ed07349)

Attempted: racket

Partial log (click to expand)
```
/nix/store/p8gnf8wcdlsj0wk7j05vfsgszria7agh-racket-6.12/bin/.plt-web-server-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/sh"
/nix/store/p8gnf8wcdlsj0wk7j05vfsgszria7agh-racket-6.12/bin/.raco-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/sh"
/nix/store/p8gnf8wcdlsj0wk7j05vfsgszria7agh-racket-6.12/bin/.scribble-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/sh"
/nix/store/p8gnf8wcdlsj0wk7j05vfsgszria7agh-racket-6.12/bin/.setup-plt-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/sh"
/nix/store/p8gnf8wcdlsj0wk7j05vfsgszria7agh-racket-6.12/bin/.slatex-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/sh"
/nix/store/p8gnf8wcdlsj0wk7j05vfsgszria7agh-racket-6.12/bin/.slideshow-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/sh"
/nix/store/p8gnf8wcdlsj0wk7j05vfsgszria7agh-racket-6.12/bin/.swindle-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/p8gnf8wcdlsj0wk7j05vfsgszria7agh-racket-6.12...
wrong ELF type
/nix/store/p8gnf8wcdlsj0wk7j05vfsgszria7agh-racket-6.12
```
