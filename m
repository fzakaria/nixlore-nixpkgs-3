From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: enable webrender
Date: Sun, 10 Dec 2017 11:22:44 +0000
Message-ID: <32515.c350541334@nixpkgs.nixlore.dev>
In-Reply-To: <32515@nixpkgs.nixlore.dev>
References: <32515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32515#issuecomment-350541334
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you think it is good eniough just leave it as it is.
I did a small check through other distros and found that none of them enable it yet. The one candidate that I found (OpenBSD) ships with `=build` which sounded like a sane decision to me. Maybe they are just more cautious in general.

Personally I would prepfer having it in my firefox build (at least with `=build` or better enabled by default)

Are you familiar with the configure system of Firefox? There is a comment about sandboxing in our `common.nix` but I can not find that in the new configure system of Firefox. That reference can likely be removed if they do not provide that switch anymore.
