From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] New lib.makeFullPerlPath function
Date: Sat, 18 Aug 2018 10:25:17 +0000
Message-ID: <45260.c414048135@nixpkgs.nixlore.dev>
In-Reply-To: <45260@nixpkgs.nixlore.dev>
References: <45260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45260#issuecomment-414048135
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all, great contribution.

I’d wager the more general function, `closePropagation` is in `deprecated.nix` for a reason. I cannot find a comment or release note describing said reason, though. My guess is that it doesn’t play well with stuff like cross-compilation (cc @Ericson2314). We should document deprecation better.

I’d wait with introducing this until we know why `closePropagation` is deprecated in the first place. Maybe also cc @aszlig?
