From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: simplify some dependency cycles
Date: Mon, 16 Jul 2018 21:00:39 +0000
Message-ID: <43627.r137593815@nixpkgs.nixlore.dev>
In-Reply-To: <43627@nixpkgs.nixlore.dev>
References: <43627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43627#pullrequestreview-137593815
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/cc @vcunat @domenkozar
`glib-tested` was a part of `release.nix` until it was removed in c21f9365b805491351e500e53bff66d0e50af472, probably due to mysterious Nix failures on Hydra. Its build has not been failing since then.
