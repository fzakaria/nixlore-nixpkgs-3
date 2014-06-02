From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Vim huge nogui
Date: Mon, 02 Jun 2014 15:01:29 +0000
Message-ID: <2808.c44847943@nixpkgs.nixlore.dev>
In-Reply-To: <2808@nixpkgs.nixlore.dev>
References: <2808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2808#issuecomment-44847943
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm, don't we already have enough Vim variants? This is probably pretty confusing for users (especially the mysterious "wrapper" variants).

Perhaps; I'm open to suggestions for improvement.

Implementation approach aside, this feature is still very much needed. Many of those packages don't build on Darwin (yet), and for terminal users like myself, the X/GTK/etc packages are just bloat.

I'll open a ticket to discuss cleaning up the vim packages after I give it a little more thought. In the meantime, though, I think this is still a useful PR as-is.
