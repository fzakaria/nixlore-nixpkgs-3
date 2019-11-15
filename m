From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xerox6280: init at 1.0-1
Date: Fri, 15 Nov 2019 17:41:57 +0000
Message-ID: <73465.r317768446@nixpkgs.nixlore.dev>
In-Reply-To: <73465@nixpkgs.nixlore.dev>
References: <73465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73465#pullrequestreview-317768446
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi! :wave: Thanks for your first contribution!

Some changes at first glance:

 * A derivation, lost in directories, won't be useful, it will need an attribute name and reference in `pkgs/top-level/all-packages.nix`.
 * Ideally, if not too much of a burden for you, it would be best that you split the addition of yourself to `maintainers/maintainer-list.nix` into a separate commit.

In addition to the inline comments.
