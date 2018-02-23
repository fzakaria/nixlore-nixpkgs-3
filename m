From: "vitiral" <vitiral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: newbie help/documentation: what to do when switching to the unstable channel in nixos?
Date: Fri, 23 Feb 2018 23:33:55 +0000
Message-ID: <35411.c368169742@nixpkgs.nixlore.dev>
In-Reply-To: <35411@nixpkgs.nixlore.dev>
References: <35411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35411#issuecomment-368169742
X-GitHub-Login: vitiral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so there is no way around using nix-channel (except the rebuild-twice solution you mention) except a local git repo, which honestly sounds reasonable to me. Can that option be added to the guide to be more clear?

Thanks for the clarification on `autoUpgrade` and `stateVersion`. It is _crazy awesome_ to me that `stateVersion` allows you to use _unstable packages_ but simultaneously _preserve stable "configuration defaults"_. That is super cool. However, searching through the current manual I can't find your quote :frowning: 

Regardless, can that information be placed more front-and-center in upgrading? Thanks a ton!
