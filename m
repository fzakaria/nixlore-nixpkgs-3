From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can we tune "ghc -j" by passing appropriate +RTS flags?
Date: Tue, 20 Nov 2018 12:19:18 +0000
Message-ID: <35205.c440253895@nixpkgs.nixlore.dev>
In-Reply-To: <35205@nixpkgs.nixlore.dev>
References: <35205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35205#issuecomment-440253895
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hope with https://www.youtube.com/watch?v=7_ig6r2C-d4 we can give @bgamari a bit more credibility here to make the right call (that can be properly measured some day if someone wants to).

@bgamari should we increase nursery with each core? Something like `+RTS -A (32 * $CORES)M`
