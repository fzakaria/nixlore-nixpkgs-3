From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Sort the maintainer-list
Date: Thu, 23 Jan 2020 20:06:56 +0000
Message-ID: <77784.c577853068@nixpkgs.nixlore.dev>
In-Reply-To: <77784@nixpkgs.nixlore.dev>
References: <77784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77784#issuecomment-577853068
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd also say its not worth doing it, at least not in a one-off fashion. If we would introduce CI to keep this from happening in the future at the same time, that might be worth thinking about.

But in its current state it will just make `git blame` less useful and then inevitably get un-sorted again after a while.
