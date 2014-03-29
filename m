From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add julia 0.2.1 release
Date: Sat, 29 Mar 2014 06:02:03 +0000
Message-ID: <2048.c38987853@nixpkgs.nixlore.dev>
In-Reply-To: <2048@nixpkgs.nixlore.dev>
References: <2048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2048#issuecomment-38987853
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

git version is mostly useful for overriding it with a fresh checkout if something goes wrong in the release version. I would prefer to keep it (maybe with a warning or something like that). 

As for making me maintainer: I do think that it is reasonable to make me a maintainer of an expression directly derived from mine if it adds less than ten Hydra jobs to my subscription: it is less of a hassle to remove myself from the list than to check which packages mostly consisting of my code lack me in the maintainer list.

Of course this doesn't work like that for people without direct commit access.
