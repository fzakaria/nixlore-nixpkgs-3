From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add nix-prefetch-source
Date: Thu, 12 Jan 2017 11:53:56 +0000
Message-ID: <21734.c272145023@nixpkgs.nixlore.dev>
In-Reply-To: <21734@nixpkgs.nixlore.dev>
References: <21734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21734#issuecomment-272145023
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am still 👎 on this PR since it adds another way how to run updates for packages in nixpkgs.

I don't have time during the week but I would like to look over the coming weekend the ideas from this PR and #21766 and make sure they work with ``maintainers/scripts/update.nix`` and propose a new PR with changes we can all agree upon. I'm sure if I would documented my work on ``./maintainers/scripts/updates.nix`` properly then this would avoid this confusion or at least part of it. I'll make sure docs are also part of my weekend todo.
