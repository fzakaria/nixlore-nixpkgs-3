From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gobject-introspection: Fix macos shared lib paths
Date: Tue, 13 Nov 2018 09:17:26 +0000
Message-ID: <46310.c438193271@nixpkgs.nixlore.dev>
In-Reply-To: <46310@nixpkgs.nixlore.dev>
References: <46310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46310#issuecomment-438193271
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar What sort of tests are you thinking of?

I would think that if the `haskellPackages.gi-atk` package can be built, it would be a sign that this PR works?

I cherry-picked the change from this PR to the top of current `master` and confirmed that both ATK and `haskellPackages.gi-atk` compiled on darwin:

https://github.com/cdepillabout/nixpkgs/commit/d753fb72fdc17646d16ee1f6587821508f6ffeb5

(However, now I am having trouble with https://github.com/NixOS/nixpkgs/issues/41340. I don't think it is related to this patch.)
