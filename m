From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: clean up old versions of packages
Date: Fri, 14 Jul 2017 09:30:35 +0000
Message-ID: <25375.c315315624@nixpkgs.nixlore.dev>
In-Reply-To: <25375@nixpkgs.nixlore.dev>
References: <25375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25375#issuecomment-315315624
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That should be 

- `mypackage = callPackage ../development/python-modules/mypackage/default.nix { };`.

Please, go ahead. A commit per package and indeed a reference here would be helpful.
