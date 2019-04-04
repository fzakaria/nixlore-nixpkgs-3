From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torcs: anonscm.debian.org has moved
Date: Thu, 04 Apr 2019 20:47:53 +0000
Message-ID: <58978.c480057634@nixpkgs.nixlore.dev>
In-Reply-To: <58978@nixpkgs.nixlore.dev>
References: <58978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58978#issuecomment-480057634
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to pin these patches to a commit since master is mutable.

So look at https://salsa.debian.org/games-team/torcs/tree/master/debian/patches
and pick the latest commit for the patch in the url

https://salsa.debian.org/games-team/torcs/raw/fb0711c171b38c4648dc7c048249ec20f79eb8e2/debian/patches/gcc6-isnan.patch
