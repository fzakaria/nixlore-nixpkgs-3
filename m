From: "mkawalec" <mkawalec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: callHackage creates infinite recursion in package overrides
Date: Mon, 20 Aug 2018 08:26:07 +0000
Message-ID: <45307.c414237683@nixpkgs.nixlore.dev>
In-Reply-To: <45307@nixpkgs.nixlore.dev>
References: <45307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45307#issuecomment-414237683
X-GitHub-Login: mkawalec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, good reasoning. I'll try to find the time to write a blog post to tell people to use the latter method, in case cabal2nix depends (transitively) on some other package they're overriding.
