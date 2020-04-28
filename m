From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cabal-install: wrap to put binutils and ghc into scope
Date: Tue, 28 Apr 2020 05:56:09 +0000
Message-ID: <85136.r401516275@nixpkgs.nixlore.dev>
In-Reply-To: <85136@nixpkgs.nixlore.dev>
References: <85136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85136#pullrequestreview-401516275
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

That change causes trouble for people with non-trivial setups, especially those who use Nix on a non-NixOS host system.
