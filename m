From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: 6.12.06 -> 6.18.04
Date: Sat, 14 Dec 2019 17:00:40 +0000
Message-ID: <75569.c565734347@nixpkgs.nixlore.dev>
In-Reply-To: <75569@nixpkgs.nixlore.dev>
References: <75569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75569#issuecomment-565734347
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll open up a different PR to fix the packages broken on master

I appreciate this a lot. However, I think the time has come to remove `python27Packages.root_numpy` and `python27Packages.rootpy` packages. The first one is replaced by `pythonPackages.uproot` аnd there are some developments to do that in ROOT itself, it seems. The second one could work without the `root_numpy` dependency, but, I assume, the package has become a bit stale, and, judging by its issue tracker, it will not work with ROOT 6.18
