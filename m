From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt3: fix build after multiple-outputs change
Date: Sat, 16 Jul 2016 18:45:02 +0000
Message-ID: <17014.c233144912@nixpkgs.nixlore.dev>
In-Reply-To: <17014@nixpkgs.nixlore.dev>
References: <17014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17014#issuecomment-233144912
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like these are the only ones in nixpkgs:
- https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/instant-messengers/twinkle/default.nix
- https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/graphics/lprof/default.nix (has no update)
- https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/taskjuggler/default.nix (has an update, not sure if it is still using qt3.)

Reference: http://search.nix.gsc.io/?q=qt3

---

Review status: 0 of 1 files reviewed at latest revision, all discussions resolved, some commit checks failed.

---

_Comments from [Reviewable](https://reviewable.io:443/reviews/nixos/nixpkgs/17014#-:-KMp01jTlkH0tn8mhRi2:1635128304)_
