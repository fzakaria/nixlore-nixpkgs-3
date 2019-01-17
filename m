From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gap: install libgap, add packageSet option
Date: Thu, 17 Jan 2019 08:48:38 +0000
Message-ID: <54127.c455090266@nixpkgs.nixlore.dev>
In-Reply-To: <54127@nixpkgs.nixlore.dev>
References: <54127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54127#issuecomment-455090266
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay. The main question of this PR is: Is it reasonable to default to only keeping "standard" packages, that is:

- GAPDoc
- primgrp
- SmallGrp
- transgrp
- atlasrep
- autpgrp
- alnuth
- crisp
- ctbllib
- FactInt
- fga
- irredsol
- laguna
- polenta
- polycyclic
- resclasses
- sophus
- tomlib

While also offering the option to either keep all packages (current default behaviour but very large) or keep the absolute minimal package set:

- GAPDoc
- primgrp
- SmallGrp
- transgrp
