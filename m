From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tailscale: init at 0.94-236.
Date: Mon, 10 Feb 2020 21:59:51 +0000
Message-ID: <78008.c584378507@nixpkgs.nixlore.dev>
In-Reply-To: <78008@nixpkgs.nixlore.dev>
References: <78008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78008#issuecomment-584378507
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danderson Since the client is now [open-sourced](https://github.com/tailscale/tailscale) (congrats, btw!), would it make sense to drop this PR in favour of one that builds the client instead?

FWIW, I've packaged it in my own repository [over here](https://git.tazj.in/commit/?id=9e38e02c46111ef6e150d1f6933c92dc62433f1a) but think it probably makes sense for you to be the maintainer here.
