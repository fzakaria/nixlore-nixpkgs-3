From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Update default Haskell compiler to GHC 7.8.3 (and other stuff)
Date: Thu, 10 Jul 2014 15:55:54 +0000
Message-ID: <3232.c48624372@nixpkgs.nixlore.dev>
In-Reply-To: <3232@nixpkgs.nixlore.dev>
References: <3232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3232#issuecomment-48624372
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra has trouble dealing with the amount of packages that we have right now, and the Haskell package set is quite large. For that reason, I'd prefer to avoid having two variants of the Haskell package set active at the same time. Hydra always builds the compiler itself, though.
