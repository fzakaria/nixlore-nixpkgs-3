From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freedesktop modules: disable by default
Date: Tue, 13 Aug 2019 15:34:24 +0000
Message-ID: <45920.c520886737@nixpkgs.nixlore.dev>
In-Reply-To: <45920@nixpkgs.nixlore.dev>
References: <45920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45920#issuecomment-520886737
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I still think we should do this. We now have some precedent in that `xdg.portals.enable` is set to `false` by default.

That's mostly because it's not quite there yet to being able to be used by everyone, and it brings in rather large dependencies.
