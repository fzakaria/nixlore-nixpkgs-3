From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix accelerate, updating to git versions
Date: Mon, 07 Aug 2017 14:13:30 +0000
Message-ID: <27617.c320675008@nixpkgs.nixlore.dev>
In-Reply-To: <27617@nixpkgs.nixlore.dev>
References: <27617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27617#issuecomment-320675008
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd suggest to upload new (renamed?) packages to hackage since we have this all automated. Pinning down versions in Nix itself is manual and requires too much work (that's what we want to avoid with automation).

Best to make a separate PR for cabal2nix changes, I think those can be merged.
