From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing man pages for packages with multiple outputs
Date: Wed, 04 Apr 2018 19:05:03 +0000
Message-ID: <24717.c378710788@nixpkgs.nixlore.dev>
In-Reply-To: <24717@nixpkgs.nixlore.dev>
References: <24717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24717#issuecomment-378710788
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just wondering, though. I don't use `nix-env` much, so I didn't look at the related code very carefully. But from the top of my head, why can't `nix-env` and etc just use `pkgs.buildEnv` to build user environments (I mean, always, by default)? It would then be easy to have the effect of #35884 without any side-effects by just configuring that call to `pkgs.buildEnv`. No?
