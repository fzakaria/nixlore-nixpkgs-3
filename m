From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dynamic libraries are not linked in ghci when using `nix-shell --run cabal new-repl`
Date: Mon, 25 Mar 2019 19:44:41 +0000
Message-ID: <56860.c476349367@nixpkgs.nixlore.dev>
In-Reply-To: <56860@nixpkgs.nixlore.dev>
References: <56860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56860#issuecomment-476349367
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Yeah, so `configureFlags` might work better. In any case, we should definitely export at least `configureFlags` to enable stuff like this, even though it won't be perfect.

Oh but I guess it's not that easy with multiple packages..
