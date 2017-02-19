From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add ocaml-cow & update needed ocaml-packages (especially async_ssl related stuff)
Date: Sun, 19 Feb 2017 11:29:15 +0000
Message-ID: <22967.c280912956@nixpkgs.nixlore.dev>
In-Reply-To: <22967@nixpkgs.nixlore.dev>
References: <22967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22967#issuecomment-280912956
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took care of the `uri` update in d2a4a84f00019596006cf218df9f8b143c7d624d, and cherry-picked the init of `cow` in a452714799b36fae4c34e7167122d2b26ff07747 (after fixing the propagated inputs).

How did you end up touching `ipaddr` and `async_ssl`?

All this `_p4` stuff is an ugly mess; we need to find a proper way to deal with several incompatible versions of the set of `core` libraries…
