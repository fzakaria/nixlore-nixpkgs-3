From: "meditans" <meditans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-ghc-mod: update to 5.0.1.1
Date: Mon, 08 Sep 2014 01:46:59 +0000
Message-ID: <3768.c54769194@nixpkgs.nixlore.dev>
In-Reply-To: <3768@nixpkgs.nixlore.dev>
References: <3768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3768#issuecomment-54769194
X-GitHub-Login: meditans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I installed ghcMod_5_0_1_1 from nixos-unstable. Now, within emacs, when I do `M-x ghc-debug`, I get the library executable `5.0.1.1` and the emacs lisp version `5.0.0`, both installed in locations controlled by nix (no fumbling around with melpa).

@Fuuzetsu, can you check if it's the same for you?
