From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib: introduce binPath
Date: Sun, 03 Nov 2019 17:24:30 +0000
Message-ID: <67392.c549159506@nixpkgs.nixlore.dev>
In-Reply-To: <67392@nixpkgs.nixlore.dev>
References: <67392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67392#issuecomment-549159506
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Once the API is stable I also think that tools like nix-bundle and dockerTools.buildImage can be adapted to work 99% of the time. `nix-bundle nixpkgs.hello` => get a distributable image

Yeah! That would be really nice. I had an old issue about this a while back:

https://github.com/NixOS/nix/issues/2154

@edolstra wants to use the "defaultApp" in Flakes to accomplish this (https://github.com/NixOS/nix/pull/2909), but we may be able to have some way to put this on plain derivations.
