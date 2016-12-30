From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `intero` is broken: `stack` cannot run `intero`
Date: Fri, 30 Dec 2016 22:35:15 +0000
Message-ID: <21495.c269830618@nixpkgs.nixlore.dev>
In-Reply-To: <21495@nixpkgs.nixlore.dev>
References: <21495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21495#issuecomment-269830618
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You need to let stack manage your haskell packages if you want to use intero.

Ouch.  This has only really just started to sink in..

This is scary.  So the fine and dandy definitions I make in `shell.nix` are relevant no longer?  Centralised stack-driven package management?

But nix-driven environment creation _used to work_ with not-so-much-older stack/intero (nixpkgs commit `96e1220813888f8870de6c3f323db4435f38e849`, December 12 2016)!

And intero was booting up instantly, happily picking up whatever was constructed by nix..

Are we giving up on this?
