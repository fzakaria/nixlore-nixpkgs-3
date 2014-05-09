From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Rework the knot-tying code for defining Haskell packages.
Date: Fri, 09 May 2014 18:34:03 +0000
Message-ID: <2576.c42698769@nixpkgs.nixlore.dev>
In-Reply-To: <2576@nixpkgs.nixlore.dev>
References: <2576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2576#issuecomment-42698769
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for merging.  I have some more interesting things in the works to start taking advantage of this refactoring.

I hadn't seen your haskell-updates.  It looks nice, though orthogonal to my changes.  It should be straightforward to merge them.

Regarding you email to the nix-dev list, I endorse all your recommendations.  And definitely keep some old versions such as ghc 6.10.4 around if reasonable.  I was using that version of ghc yesterday.
