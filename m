From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: several packages are brokten due to Qt
Date: Sun, 26 Jan 2020 22:56:04 +0000
Message-ID: <78527.c578551965@nixpkgs.nixlore.dev>
In-Reply-To: <78527@nixpkgs.nixlore.dev>
References: <78527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78527#issuecomment-578551965
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a duplicate of https://github.com/NixOS/nixpkgs/issues/65399.

> Can't this be fixed for all packages? It does not make much sense to open an issue for every affected package...
> (And can such changes in the future please NOT break lots of packages?)

The change wasn't actually meant to break a lot of packages. It was actually because there was an overwhelming amount of packages in nixpkgs not being packaged properly per the Qt documentation.
It was discussed in the aforementioned thread how it could be fixed all at once, but I think people's time was just limited.
