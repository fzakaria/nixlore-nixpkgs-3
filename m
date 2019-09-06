From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraft: 2015-07-24 -> 2.1.5965 (closes #68123)
Date: Fri, 06 Sep 2019 08:18:56 +0000
Message-ID: <68175.c528760339@nixpkgs.nixlore.dev>
In-Reply-To: <68175@nixpkgs.nixlore.dev>
References: <68175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68175#issuecomment-528760339
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this json file has links to the launcher files
* https://launchermeta.mojang.com/mc/launcher.json

I see no mention of a permalink for a debian file. Perhaps looking at an ubuntu ppa could yield some info. I've also looked at all references to minecraft launcher on repology and they either use that link to the debian file, the one I've mentioned, or completely vendor the binary. I don't think we technically lose anything from fetching the files from flathub, it would be much worse to add them in tree.
Not to mention the icon in the debian file isn't exactly very valuable, it's just one and symbolic, flathub has better data there anyway.
