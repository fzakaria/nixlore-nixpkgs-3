From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Noto Fonts need to be updated
Date: Tue, 04 Dec 2018 08:33:04 +0000
Message-ID: <51498.c444014659@nixpkgs.nixlore.dev>
In-Reply-To: <51498@nixpkgs.nixlore.dev>
References: <51498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51498#issuecomment-444014659
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like the nix expression might want to build from source since there don't seem to be consistent/recent tags/releases for the font itself on GitHub. 

The AUR PKGBUILD can be used for inspiration: https://git.archlinux.org/svntogit/packages.git/tree/trunk/PKGBUILD?h=packages/noto-fonts
