From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.reflex: dontCheck
Date: Sun, 09 Jun 2019 22:19:13 +0000
Message-ID: <62876.c500250046@nixpkgs.nixlore.dev>
In-Reply-To: <62876@nixpkgs.nixlore.dev>
References: <62876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62876#issuecomment-500250046
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I honestly don't know. I'm not that clear on the haskell infra, or why any given version of a package is the nixpkgs default.

`haskell-src-exts` is overridden in three packages: `hlint`, `hoogle`, and `lambdabot-plugins`. So you'd have to depend on one of those and use `haskell-src-exts` some other way as well, which seems rare.
