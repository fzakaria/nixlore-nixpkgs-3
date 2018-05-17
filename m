From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell generic-builder: add doHpack (defaults to false)
Date: Thu, 17 May 2018 16:21:46 +0000
Message-ID: <40557.c389925535@nixpkgs.nixlore.dev>
In-Reply-To: <40557@nixpkgs.nixlore.dev>
References: <40557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40557#issuecomment-389925535
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This change adds two lines and introduces no recompilations.

Yes, it is true that the implementation is very straightforward. I'm not so much concerned by code complexity here but rather by "featureritis", i.e. we're adding specialized capabilities to our generic builder here that (a) Nixpkgs doesn't need and that (b) can be easily accomplished by other means. Therefore, I'd I would prefer not to commit to this API. It's just not necessary.
