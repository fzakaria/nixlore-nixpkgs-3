From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [wip] nixos/lsb.nix: init
Date: Tue, 04 Feb 2020 08:22:48 +0000
Message-ID: <78798.c581793991@nixpkgs.nixlore.dev>
In-Reply-To: <78798@nixpkgs.nixlore.dev>
References: <78798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78798#issuecomment-581793991
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>@7c6f434c by _server_ and _workstation_ I did not mean exact the use cases of server and workstation, it is just to mark the dichotomy of 
> * systems closely supervised by a human, so the flexibility is more important then enforcing rules vs.
> * something deployed en mass with containers and EC2 on the extreme end.
>
>They could be called using old-fashioned _master_ and _slave_ (and it would be more accurate) :)

Slave is the one closely supervised, right?

I guess pet/cattle dichotomy is _almost_ there.

>So the exceptions like "long-living multi-user servers" are _workstation_ in this axis.

I specifically gave an example where very much a «pet» system needed the «cattle» features to move forward (bisecting Xorg setup on a laptop)
