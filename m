From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `lib.isStorePath': Don't error on lists-of-derivations as input
Date: Mon, 17 Aug 2015 12:27:03 +0000
Message-ID: <9278.c131799065@nixpkgs.nixlore.dev>
In-Reply-To: <9278@nixpkgs.nixlore.dev>
References: <9278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9278#issuecomment-131799065
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My initial reaction is why you (or someone else) would expect `isStorePath` to accept a list or do anything sensible with it. My assumption is that you'd `map` or `filter` or something similar.

Is there existing code written that expects that to work? It's not very clear from what you wrote above.
