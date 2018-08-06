From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] check-meta.nix: implement `config.permittedUnfreePackages`
Date: Mon, 06 Aug 2018 18:38:45 +0000
Message-ID: <44518.c410809582@nixpkgs.nixlore.dev>
In-Reply-To: <44518@nixpkgs.nixlore.dev>
References: <44518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44518#issuecomment-410809582
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO `check-meta.nix` is already over-engineered enough, so let's not make it even more complicated.

Also, `permitted` -> `allowed` for consistency.
