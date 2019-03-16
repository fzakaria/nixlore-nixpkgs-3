From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.32
Date: Sat, 16 Mar 2019 22:20:39 +0000
Message-ID: <57027.c473597384@nixpkgs.nixlore.dev>
In-Reply-To: <57027@nixpkgs.nixlore.dev>
References: <57027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57027#issuecomment-473597384
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ad `dconf`, perhaps “[some flavors of Unix](https://docs.python.org/3.7/library/os.html#os.pipe2)” does not include Darwin. I would not call it a blocker since we eliminated `dconf` from most Mac packages.

:+1: ,  looks like we were investigating that synchronously 

> If not separately noted, all functions that claim “Availability: Unix” are supported on Mac OS X, which builds on a Unix core.

So it probably isn't then.
