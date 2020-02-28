From: "eamsden" <eamsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix: cross-compilation adds native bash to the closure
Date: Fri, 28 Feb 2020 14:31:25 +0000
Message-ID: <81153.c592538211@nixpkgs.nixlore.dev>
In-Reply-To: <81153@nixpkgs.nixlore.dev>
References: <81153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81153#issuecomment-592538211
X-GitHub-Login: eamsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, I think we should provide some working nix in nixpkgs. If the `substitute --substForVar` hack works, would you be up for adding a PR for it? This might also be useful to backport to 20.03 (cc @worldofpeace )
> 
I'll try to get to that later today. I have to look at how the paths are used in nix to see if it wants a path to the binary or just the base storepath.
