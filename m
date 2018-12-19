From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luigi: enable local modules discovery
Date: Wed, 19 Dec 2018 17:33:57 +0000
Message-ID: <51901.c448680243@nixpkgs.nixlore.dev>
In-Reply-To: <51901@nixpkgs.nixlore.dev>
References: <51901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51901#issuecomment-448680243
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, seems like this is the standard way to invoke `luigi`; in that case this seems fine (and possibly even preferable).  There's a brief comment in that list saying that `sys.path` has to have `my_module` in it, but doing that kind of thing in NixOS can be challenging for beginners.

BTW, feel free to add yourself to the maintainers list for this package if you're interested in helping to update, test, and improve it -- there's a good chance you know more about luigi than I do!  (No pressure if you're not inclined.)
