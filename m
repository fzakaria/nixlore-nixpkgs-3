From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/virtualbox: Adds more options to virtualbox-image.nix
Date: Tue, 03 Jul 2018 00:07:18 +0000
Message-ID: <42699.r133814290@nixpkgs.nixlore.dev>
In-Reply-To: <42699@nixpkgs.nixlore.dev>
References: <42699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42699#pullrequestreview-133814290
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm always a bit worried about cost vs. benefit of adding options. The cost is that a NixOS system takes longer to evaluate, and every single option contributes to that (I think it's about linear in the amount of options). The benefit is how many people actually end up using these options and finding them useful.

That said, I think these option are alright, I would be complaining more if it were [over 1000 options](https://github.com/NixOS/nixpkgs/pull/27958).

Reviewed-by: infinisil <infinisil@users.noreply.github.com>
