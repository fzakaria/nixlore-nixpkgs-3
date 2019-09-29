From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtk3-nocsd: init at 3.0.1
Date: Sun, 29 Sep 2019 21:32:17 +0000
Message-ID: <70030.c536343213@nixpkgs.nixlore.dev>
In-Reply-To: <70030@nixpkgs.nixlore.dev>
References: <70030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70030#issuecomment-536343213
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure there are other ways to disable CSD to enable SSD in gtk than this.
Not to mention, I'm not really fond of having something in the official nixpkgs repository that's purely a "hack". Also a hack that hasn't seen contributions in 3 or so years.
I do see other distro's have packaged it
* https://repology.org/project/gtk3-nocsd/versions

but it seems to one of those things that might already be abandoned, and thusly if I were to merge this it would add to the abondonware we already have in nixpkgs.
