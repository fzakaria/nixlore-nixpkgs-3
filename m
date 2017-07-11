From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] faker: 0.0.4 -> 0.7.17 (and related changes)
Date: Tue, 11 Jul 2017 01:04:28 +0000
Message-ID: <27106.c314292897@nixpkgs.nixlore.dev>
In-Reply-To: <27106@nixpkgs.nixlore.dev>
References: <27106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27106#issuecomment-314292897
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works just fine.
Master (as of right now) lists all the good stuff :)

Also:

```bash
~ λ nix-env --version
nix-env (Nix) 1.11.11
~ λ readlink -e $(type -p nix-env) 
/nix/store/ypy3xhz1p5bf472nphhdq1z73khsx8rc-nix-1.11.11/bin/nix-env
~ λ readlink -e $(type -p nox-review)
/nix/store/jqbxpps9nmagav3fx328s59l42h8rl69-nox-0.0.5/bin/nox-review
```
