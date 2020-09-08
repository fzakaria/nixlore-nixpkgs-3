From: "david-janssen" <david-janssen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: KMonad
Date: Tue, 08 Sep 2020 21:01:41 +0000
Message-ID: <84550.c689134336@nixpkgs.nixlore.dev>
In-Reply-To: <84550@nixpkgs.nixlore.dev>
References: <84550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84550#issuecomment-689134336
X-GitHub-Login: david-janssen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey there,

I'm the core developer of KMonad. Just want to say it is very cool to see you guys adding it to nixpkgs. I also wanted to mention that I do actually have statically compiled binaries on the releases of the kmonad github page. Used `static-haskell-nix`. Here's a link to the most recent one: https://github.com/david-janssen/kmonad/releases/download/0.4.0/kmonad-0.4.0-linux

Would that save people loads of compilation time? Or are these builds cached somewhere automatically? Not too nix-savvy I'm afraid.

EDIT: Oh, and I will be putting the code on Hackage as requested, after I've fixed up the haddocks.
