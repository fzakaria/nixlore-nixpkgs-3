From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.moto's dependencies collide with each other
Date: Tue, 23 Jul 2019 21:19:06 +0000
Message-ID: <65287.c514387839@nixpkgs.nixlore.dev>
In-Reply-To: <65287@nixpkgs.nixlore.dev>
References: <65287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65287#issuecomment-514387839
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having a collision between `__init__` files in the backports package implies that one or more of those packages is using the wrong namespaces convention. See e.g. https://bitbucket.org/ambv/configparser/issues/17/importerror-when-used-with-other-backports
