From: "stapelberg" <stapelberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dstat: fix pluginpath
Date: Sun, 19 Apr 2020 16:08:30 +0000
Message-ID: <80151.c616171659@nixpkgs.nixlore.dev>
In-Reply-To: <80151@nixpkgs.nixlore.dev>
References: <80151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80151#issuecomment-616171659
X-GitHub-Login: stapelberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With no port to `python3` the future of this package doesn't look good.

upstream actually implemented python3 support before abandoning the project: https://github.com/dstat-real/dstat/commits/master

Arch Linux further modifies the source to address some deprecation warnings: https://git.archlinux.org/svntogit/community.git/tree/trunk/PKGBUILD?h=packages/dstat#n30
