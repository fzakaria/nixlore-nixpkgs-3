From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket: 6.11 -> 6.12
Date: Sun, 28 Jan 2018 22:00:44 +0000
Message-ID: <34365.r92067407@nixpkgs.nixlore.dev>
In-Reply-To: <34365@nixpkgs.nixlore.dev>
References: <34365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34365#pullrequestreview-92067407
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34365)

Partial log (click to expand)
```
/nix/store/hmdy6zq34vq0761l4lym9cl3piw9b6gc-racket-6.12/bin/.drracket-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/sh"
/nix/store/hmdy6zq34vq0761l4lym9cl3piw9b6gc-racket-6.12/bin/.gracket-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/sh"
/nix/store/hmdy6zq34vq0761l4lym9cl3piw9b6gc-racket-6.12/bin/.setup-plt-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/sh"
/nix/store/hmdy6zq34vq0761l4lym9cl3piw9b6gc-racket-6.12/bin/.gracket-text-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/sh"
/nix/store/hmdy6zq34vq0761l4lym9cl3piw9b6gc-racket-6.12/bin/.pdf-slatex-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/sh"
/nix/store/hmdy6zq34vq0761l4lym9cl3piw9b6gc-racket-6.12/bin/.plt-r6rs-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/sh"
/nix/store/hmdy6zq34vq0761l4lym9cl3piw9b6gc-racket-6.12/bin/.mztext-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-racket-6.12.drv-0 in /nix/store/hmdy6zq34vq0761l4lym9cl3piw9b6gc-racket-6.12...
wrong ELF type
/nix/store/hmdy6zq34vq0761l4lym9cl3piw9b6gc-racket-6.12
```
