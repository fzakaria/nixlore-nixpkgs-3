From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages.{hiredis,aioredis,channels_redis,django-crispy-forms,django-filter}: init; Added baddecisionsalex to maintainers.
Date: Thu, 27 Jun 2019 19:17:07 +0000
Message-ID: <63545.c506476020@nixpkgs.nixlore.dev>
In-Reply-To: <63545@nixpkgs.nixlore.dev>
References: <63545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63545#issuecomment-506476020
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no hurry.

Probably the least confusing way of editing underlying commits when they're quite well separated is to add (again, separate) commits on top of the existing ones with temporary commit comments (e.g. `TMP aioredis`) and then doing an interactive rebase (`git rebase -i <base commit>`) to reorder the commits and `fixup` the temporary ones, folding them into their corresponding original commits.
