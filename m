From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (nix.package = pkgs.nixUnstable) running basic nix-shell or nix-repl commands causes user to be logged out
Date: Sat, 24 Feb 2018 22:33:33 +0000
Message-ID: <35485.c368265609@nixpkgs.nixlore.dev>
In-Reply-To: <35485@nixpkgs.nixlore.dev>
References: <35485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35485#issuecomment-368265609
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Edit: looks like I'm unable to reproduce at 831ef4756e372bfff77332713ae319daa3a42742 (ie. the same as OP).

Does this work to get the nix-info out (might tell us something)?
```
nix run nixpkgs.nix-info --command nix-info -m
```
