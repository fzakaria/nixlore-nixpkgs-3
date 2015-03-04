From: "sheganinans" <sheganinans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purescript bump
Date: Wed, 04 Mar 2015 18:25:13 +0000
Message-ID: <6637.c77215170@nixpkgs.nixlore.dev>
In-Reply-To: <6637@nixpkgs.nixlore.dev>
References: <6637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6637#issuecomment-77215170
X-GitHub-Login: sheganinans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti That makes sense that it would be in haskellng.

I guess the main trouble is that nox does not list the packages in haskell-ng, so I keep defaulting to the packages in haskellPackages on occasion. Since haskellPackages is doomed to be deprecated, should we just close the pull?
