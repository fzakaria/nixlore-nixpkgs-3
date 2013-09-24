From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Add a few python packages
Date: Tue, 24 Sep 2013 22:12:17 +0000
Message-ID: <994.c25046967@nixpkgs.nixlore.dev>
In-Reply-To: <994@nixpkgs.nixlore.dev>
References: <994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/994#issuecomment-25046967
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay here are rebased commits, tested with my local hydra to make sure nothing broke. It's ready to merge.

I now made two packages sqlalchemy(the old 0.7.10 stable) and sqlalchemy8, because some packages like sqlalchemy_imageattach and ColanderAlchemy require sqlalchemy >= 0.8, but some packages like FlexGet require sqlalchem <=0.8, so now everything works.
