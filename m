From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: callHackage creates infinite recursion in package overrides
Date: Mon, 20 Aug 2018 08:37:38 +0000
Message-ID: <45307.c414240906@nixpkgs.nixlore.dev>
In-Reply-To: <45307@nixpkgs.nixlore.dev>
References: <45307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45307#issuecomment-414240906
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is a problem with `cabal2nix`. I could reproduce it without invoking `callHackage`.
