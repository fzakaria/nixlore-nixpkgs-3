From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.trivial: add a new importJSON function
Date: Mon, 04 Apr 2016 11:45:36 +0000
Message-ID: <13552.c205260979@nixpkgs.nixlore.dev>
In-Reply-To: <13552@nixpkgs.nixlore.dev>
References: <13552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13552#issuecomment-205260979
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1, but I’d like to have the base (and conceptually nicer) case as well and then define the more specific function with it (fold over `compose`)

And of course there is a naming question. I think `compose` is a pretty well-known name, so I’m not sure if it’s a good idea to call the list function `applyList`. `composeList`? `composeL`? I chose `composeN` above because the function composes `n` functions.
