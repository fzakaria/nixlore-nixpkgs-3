From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] any-nix-shell: init at 1.1.0
Date: Mon, 08 Oct 2018 19:41:30 +0000
Message-ID: <46743.c427955622@nixpkgs.nixlore.dev>
In-Reply-To: <46743@nixpkgs.nixlore.dev>
References: <46743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46743#issuecomment-427955622
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46743&attempt_id=5f3253d7-51f1-4714-927e-4d570a7f1b9f)

Attempted: any-nix-shell

Partial log (click to expand)
```
installing
post-installation fixup
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/fwnjppny28ryfql8rmg4746x47jg5z94-any-nix-shell-1.1.0/bin
patching script interpreter paths in /nix/store/fwnjppny28ryfql8rmg4746x47jg5z94-any-nix-shell-1.1.0
/nix/store/fwnjppny28ryfql8rmg4746x47jg5z94-any-nix-shell-1.1.0/bin/.any-nix-run-wrapper: interpreter directive changed from "/bin/sh" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/sh"
/nix/store/fwnjppny28ryfql8rmg4746x47jg5z94-any-nix-shell-1.1.0/bin/.any-nix-shell-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/sh"
/nix/store/fwnjppny28ryfql8rmg4746x47jg5z94-any-nix-shell-1.1.0/bin/.any-nix-shell-wrapper: interpreter directive changed from "/bin/sh" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/sh"
/nix/store/fwnjppny28ryfql8rmg4746x47jg5z94-any-nix-shell-1.1.0/bin/nix-shell-info: interpreter directive changed from "/bin/sh" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/sh"
/nix/store/fwnjppny28ryfql8rmg4746x47jg5z94-any-nix-shell-1.1.0
```
