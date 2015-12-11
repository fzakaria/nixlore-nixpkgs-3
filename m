From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdenlive crashes on startup
Date: Fri, 11 Dec 2015 10:17:00 +0000
Message-ID: <10857.c163901405@nixpkgs.nixlore.dev>
In-Reply-To: <10857@nixpkgs.nixlore.dev>
References: <10857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10857#issuecomment-163901405
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > On GNU/Linux, the packages in Nixpkgs are ‘pure’, meaning that they have no dependencies on packages outside of the Nix store.
> 
> That seams to be false then. At least with the linked issue.

Nothing's perfect, and note that completely pure stuff has no effect on the real world ;-) (So Haskell e.g. takes the "state of the world" as an "input" to the function.) Nixpkgs on Linux is certainly far purer than anything I've heard of.
