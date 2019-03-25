From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] evince: enable all backends
Date: Mon, 25 Mar 2019 17:59:11 +0000
Message-ID: <58277.c476312215@nixpkgs.nixlore.dev>
In-Reply-To: <58277@nixpkgs.nixlore.dev>
References: <58277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58277#issuecomment-476312215
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also tried to add meson support, but there is no `meson.build` file in the release tarball--only in the git repository.

I checked and that is true, but I don't think it makes sense to note it in the [News](https://download.gnome.org/sources/evince/3.32/evince-3.32.0.news) and yet it isn't in the archive.
So maybe that's a mistake?

It's acceptable to just use `fetchFromGitLab`.
