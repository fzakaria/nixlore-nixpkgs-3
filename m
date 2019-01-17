From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gap: install libgap, add packageSet option
Date: Thu, 17 Jan 2019 11:31:11 +0000
Message-ID: <54127.c455140061@nixpkgs.nixlore.dev>
In-Reply-To: <54127@nixpkgs.nixlore.dev>
References: <54127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54127#issuecomment-455140061
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that is the case. With this PR there are 3 options:

##### gap-minimal

offers the bare necessities (->~400MB), i.e.

* GAPDoc
* primgrp
* SmallGrp
* transgrp

##### gap (the default)

additionally offers the autoloaded packages (->~700MB)

* atlasrep
* autpgrp
* alnuth
* crisp
* ctbllib
* FactInt
* fga
* irredsol
* laguna
* polenta
* polycyclic
* resclasses
* sophus
* tomlib

##### gap-full

Offers all the packages shipped with the gap distribution (->1.7G)



Does that look good?
