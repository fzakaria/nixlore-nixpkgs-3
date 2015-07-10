From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.nautilus: apply interactive_search.patch (by Daniel Wyatt)
Date: Fri, 10 Jul 2015 13:42:23 +0000
Message-ID: <8704.c120414574@nixpkgs.nixlore.dev>
In-Reply-To: <8704@nixpkgs.nixlore.dev>
References: <8704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8704#issuecomment-120414574
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I don't see why adding the option wasn't integrated upstream, i.e. all but switching the default, especially when that feature used to be in there until a few years ago. They just discuss it for years now and nothing happens https://bugzilla.gnome.org/show_bug.cgi?id=681871, while the patches _are_ available and used all the time in Ubuntu.

Normally I'd stick closer to upstream, but in this case I would favor adding the option (and personally maybe even switching the default, but that's a low priority).
