From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unfree software is unintuitively hidden for new users
Date: Wed, 13 Feb 2019 01:01:06 +0000
Message-ID: <17126.c463009886@nixpkgs.nixlore.dev>
In-Reply-To: <17126@nixpkgs.nixlore.dev>
References: <17126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17126#issuecomment-463009886
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Explicitly including it in the config file doesn't really help that much, because part of the problem is that these packages don't show up in e.g. the command-not-found handler or the nixos.org package search, which leads users to believe that the software isn't in nixpkgs at all.

Personally, I would rather see this software appear in search (with appropriate warnings if necessary) but still default `allowUnfree` to false, than have it default true but have the software still hidden in search.
