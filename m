From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.doctest-discover: Disable tests
Date: Mon, 23 Jul 2018 04:12:10 +0000
Message-ID: <43959.c406933920@nixpkgs.nixlore.dev>
In-Reply-To: <43959@nixpkgs.nixlore.dev>
References: <43959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43959#issuecomment-406933920
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I note that doctest-discover is currently pinned in configuration-hackage2nix.yaml, so I guess we have to wait for stackage to update, then update nixpkgs to pick this up?
