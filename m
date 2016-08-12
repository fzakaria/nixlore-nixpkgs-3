From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackpages.tensorflow: 0.8.0 -> 0.9.0
Date: Fri, 12 Aug 2016 09:49:53 +0000
Message-ID: <17375.c239406378@nixpkgs.nixlore.dev>
In-Reply-To: <17375@nixpkgs.nixlore.dev>
References: <17375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17375#issuecomment-239406378
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@houqp I had a look at it and `overrideDerivation` is a possibility here. On second though, I think it is best here if you just copy the current expression of 3.0.nix and rename it to say 3.0.0-beta-2.nix. That way, once tensorflow is up to date again, we can simply remove it.
