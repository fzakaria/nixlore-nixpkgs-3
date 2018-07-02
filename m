From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] heroku: 3.43.16 -> 7.5.7
Date: Mon, 02 Jul 2018 14:56:01 +0000
Message-ID: <42869.c401833220@nixpkgs.nixlore.dev>
In-Reply-To: <42869@nixpkgs.nixlore.dev>
References: <42869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42869#issuecomment-401833220
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That looses the convenience of nixpkgs such as `nix-shell -p heroku`, etc. It makes installing of heroku harder, so I'd like to understand the gain of splitting nix packages into another repo.

I understand that hydra not building is inconvenient already, but why make it even more so? :)
