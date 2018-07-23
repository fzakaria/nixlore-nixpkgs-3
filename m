From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.doctest-discover: Disable tests
Date: Mon, 23 Jul 2018 23:27:27 +0000
Message-ID: <43959.c407231997@nixpkgs.nixlore.dev>
In-Reply-To: <43959@nixpkgs.nixlore.dev>
References: <43959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43959#issuecomment-407231997
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@endgame thanks!

@nh2 to answer your question regarding process: I think we should go over all overrides periodically (ideally every time `configuration-hackage2nix.yaml` gets updated for a new LTS release) and see if the associated issues still hold.
