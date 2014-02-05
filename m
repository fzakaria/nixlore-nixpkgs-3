From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: provide a default pager for "psql"
Date: Wed, 05 Feb 2014 13:12:25 +0000
Message-ID: <1681.c34164185@nixpkgs.nixlore.dev>
In-Reply-To: <1681@nixpkgs.nixlore.dev>
References: <1681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1681#issuecomment-34164185
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I remember that Exherbo solves this with virtual packages, so in this case it would probably just depend on "a pager". That makes your Emacs argument a bit less accurate too, because things would just depend on a virtual editor package, not a specific editor. I wonder if that's something we want to consider in the future.
