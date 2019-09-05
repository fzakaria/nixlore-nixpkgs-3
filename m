From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] jailbreak-cabal: updated package needs updated Cabal library
Date: Thu, 05 Sep 2019 18:04:49 +0000
Message-ID: <68157.r284443170@nixpkgs.nixlore.dev>
In-Reply-To: <68157@nixpkgs.nixlore.dev>
References: <68157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68157#pullrequestreview-284443170
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Good catch, thank you! 

I have one minor objection: could you please copy that override into the config files for ghc 8.2.x, 8.4.x, and 8.6.x rather than putting it into the common one? I'd prefer that because ghc 8.8.x and beyond have Cabal 3.x included and therefore don't need that override.
