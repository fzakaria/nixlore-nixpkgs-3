From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `julia`, `libgit2-glib` (and therefore `gitg`) broken by `libgit2` upgrade
Date: Tue, 11 Apr 2017 12:00:22 +0000
Message-ID: <24807.c293236594@nixpkgs.nixlore.dev>
In-Reply-To: <24807@nixpkgs.nixlore.dev>
References: <24807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24807#issuecomment-293236594
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had assumed, though perhaps I'm incorrect in that, that `libgit2-glib` follows the "even version == stable" numbering system that the rest of gnome does.  So yes, 0.25 was what I was referring to as unstable.

Similarly, the only version of `gitg` that works with `libgit2-glib-0.25` is _definitely_ an unstable version, and my attempt to just pull in a patch or two didn't work.
