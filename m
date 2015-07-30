From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] WIP: splitting packages into multiple outputs
Date: Thu, 30 Jul 2015 10:23:29 +0000
Message-ID: <7701.c126264607@nixpkgs.nixlore.dev>
In-Reply-To: <7701@nixpkgs.nixlore.dev>
References: <7701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7701#issuecomment-126264607
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TODO note:

> vcunat: so .gir are only useful during build, right?
> Lethalman: vcunat, yes
> vcunat: (I wondered about .gir when working on multiple-output splitting)
> Lethalman: .gir are needed to create .typelib
> Lethalman: and because a .gir include another .gir, you need them in XDG_DATA_DIRS to be found
> Lethalman: but at runtime, only the .typelib is needed
