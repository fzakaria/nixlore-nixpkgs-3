From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modemmanager: enableParallelBuilding
Date: Sun, 19 Apr 2020 23:20:26 +0000
Message-ID: <85549.c616242234@nixpkgs.nixlore.dev>
In-Reply-To: <85549@nixpkgs.nixlore.dev>
References: <85549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85549#issuecomment-616242234
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @worldofpeace seems a bit small for staging, no? Do you just put any package with dependents into staging?

I'd put networkmanager updates in staging and I believe this should rebuild that. Also rebuilding all of gnome is taxing, and that's enough for staging to be useful (to not slow dev on master) I believe even the heuristic that nixpkgs-updates submits PRs for this package also targets staging.
