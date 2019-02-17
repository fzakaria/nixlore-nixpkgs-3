From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Curated package collections, called "channels"
Date: Sun, 17 Feb 2019 09:08:47 +0000
Message-ID: <55924.c464431829@nixpkgs.nixlore.dev>
In-Reply-To: <55924@nixpkgs.nixlore.dev>
References: <55924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55924#issuecomment-464431829
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How come these profiles are not alluded to in the NixOS Manual?

It's just [NixOS modules](https://nixos.org/nixos/manual/#sec-modularity).  You can use them to add whatever config or packages you like.  We have [a few](https://github.com/nixos/nixpkgs/tree/master/nixos/modules/profiles) of these kinds called "profiles", but it isn't really used much.

I think it would be nice to have a structured library of ready profiles for most common use cases, replacing the need for the usual distro flavors (or how would I call them, I can't say I really understand those).
