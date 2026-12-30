From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: restore devenv and cachix as channel blockers
Date: Wed, 30 Dec 2026 20:04:38 +0000
Message-ID: <609195.c8233099124@nixpkgs.nixlore.dev>
In-Reply-To: <609195@nixpkgs.nixlore.dev>
References: <609195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609195#issuecomment-8233099124
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMO channel blockers should only be stuff that could actually result in bricked NixOS installs or similar serious headaches.
> 
> More channels blockers mean more reasons that can delay channel updates and by extension security patches... in this age and timeline? No thanks

Expanding on this: Assuming no manual channel evals are triggered and the best case scenario of a fix being merged before next eval, **all** security updates for **all** packages of a channel are being blocked for hours, if not days, because of a build failure that does not pose an immediate harm to the integrity or operation of a NixOS system or Nixpkgs as a whole. 

Again, IMO unacceptable and borderline scandalous in [this day and age](https://en.wikipedia.org/wiki/Black_October_(information_security))
