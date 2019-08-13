From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] intake: 0.4.4 -> 0.5.3
Date: Tue, 13 Aug 2019 00:46:57 +0000
Message-ID: <66412.c520646636@nixpkgs.nixlore.dev>
In-Reply-To: <66412@nixpkgs.nixlore.dev>
References: <66412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66412#issuecomment-520646636
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `python37Packages.optuna` might not depend on intake, so it doesn't get grabbed in the `nix-review`.
> 
> Either way, annoying that so much has broken from a minor bump on numpy.

Oh you mean 55d82d54307e9c30ef34342e68ef615e4350b0a0 broke it? That's out of scope for this PR as I'm only intending to fix what my other PR has broke.

I kindof wish that ofborg would build all Python packages anytime one of them is changed in a PR. cc @grahamc
