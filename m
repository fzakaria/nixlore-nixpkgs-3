From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix.conf: create function for creating this file
Date: Mon, 26 Feb 2018 10:58:10 +0000
Message-ID: <35662.c368463948@nixpkgs.nixlore.dev>
In-Reply-To: <35662@nixpkgs.nixlore.dev>
References: <35662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35662#issuecomment-368463948
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we factor out the generation of nix.conf or should we have official support for exporting /etc/ entries from a NixOS system?

It would need a different approach and is of a much larger scope, but why not. 

Does your `nixosInstance` need a kernel configuration? I suppose not, unless a module that you request needs it.
