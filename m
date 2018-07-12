From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flashplayer: fix hashes
Date: Thu, 12 Jul 2018 23:57:00 +0000
Message-ID: <43412.c404685661@nixpkgs.nixlore.dev>
In-Reply-To: <43412@nixpkgs.nixlore.dev>
References: <43412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43412#issuecomment-404685661
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would expect additional libraries for the `firefox` expression to be added into the wrapper, not into the builder (as it builds perfectly fine without those). No?

`firefox-bin` is a kind of wrapper already, so it may be ok to put those there in that case, though.
