From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Port gnome3 like tests to python and udisks2
Date: Wed, 06 Nov 2019 17:20:14 +0000
Message-ID: <72860.c550412290@nixpkgs.nixlore.dev>
In-Reply-To: <72860@nixpkgs.nixlore.dev>
References: <72860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72860#issuecomment-550412290
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From IRC:
> @worldofpeace 
> jtojnar: what are the requested changes in https://github.com/NixOS/nixpkgs/pull/72860#issuecomment-550298269? I just wanted a good overview of the installed tests specifically, and having them under an attr nixosTests.gnome-installed-tests.* just made that easy. No relation to the gnome3 attr deprecation
>
> @jtojnar 
> worldofpeace I would just use nixosTests.installed-tests, and maybe pester upstream to drop gnome from its name when I have some time
>
> @worldofpeace 
> jtojnar: did that 👍️
