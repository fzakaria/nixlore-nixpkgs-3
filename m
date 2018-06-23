From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mariadb: mysql_config --include wrong on cache.nixos.org but not local build
Date: Sat, 23 Jun 2018 09:51:57 +0000
Message-ID: <42370.c399659367@nixpkgs.nixlore.dev>
In-Reply-To: <42370@nixpkgs.nixlore.dev>
References: <42370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42370#issuecomment-399659367
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out I was tired yesterday, this just got fixed in c462aa070659925c449750a1921e00b9cae7fbf1 recently and I must have confused two build paths. It's fine as of latest version off the cache.

Sorry for the noise. If anything, would that kind of fixes be worth backporting to the stable nixos-18.03 channel, or is it too trivial?
Now I know the source of the problem I'll live with a local patch just fine so closing the issue anyway.
