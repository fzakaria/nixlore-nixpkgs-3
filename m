From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam adds support for Linux namespaces
Date: Mon, 11 Nov 2019 15:46:43 +0000
Message-ID: <73191.c552497855@nixpkgs.nixlore.dev>
In-Reply-To: <73191@nixpkgs.nixlore.dev>
References: <73191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73191#issuecomment-552497855
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wucke13 that's probably fixed with https://github.com/NixOS/nixpkgs/pull/73108.

I think you must enable the namespacing manually for each game.

That might cause problems since we already use namespacing...

But i have no idea about such low level details. Waiting for some feedback from the maintainers.
