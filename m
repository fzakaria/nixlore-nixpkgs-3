From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python package set: normalize all attribute names
Date: Sat, 03 Nov 2018 13:56:58 +0000
Message-ID: <49691.c435589893@nixpkgs.nixlore.dev>
In-Reply-To: <49691@nixpkgs.nixlore.dev>
References: <49691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49691#issuecomment-435589893
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@costrouc in https://github.com/NixOS/nixpkgs/pull/49657#issuecomment-435589436

> I know this would require a lot of rebuilds and would possibly break people's configuration but I think that getting all the python package names in nixpkgs normalized is a first step before update automation could be considered.

Fixing the attribute names won't cause any rebuilds, but indeed, it will break people's configuration. 

> I think that a generated.nix is very doable and a great idea! With correct normalized package naming the only thing this tool this tool misses is extra packages and checkInputs. default.nix would get a lot shorter and simpler to write.
>
> I would be willing to work on normalizing package names.

We should look at adding a test to Nixpkgs so we can enforce this.
