From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e19: update
Date: Fri, 29 Jan 2016 22:11:10 +0000
Message-ID: <12599.c176991858@nixpkgs.nixlore.dev>
In-Reply-To: <12599@nixpkgs.nixlore.dev>
References: <12599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12599#issuecomment-176991858
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, it should not be a replacement, e16 vs e17+ is like gnome2 vs gnome3, but unlike gnome2, e16 is still maintained, we should upgrade it, not replace it.

That said... I have done some research on that how other distributions handle this, some do not have e16 at all, and some have enlightenment16. I would like that we rename `enlightenment` to `enlightenment16` and then `e19` to `enlightenment`.
But probably all of this weights on, if we find someone to maintain e16, last and first contribution to e16 was in 2009 by @civodul ... so we might be better of to just remove e16
