From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/python-test-driver: add an option to disable python linter
Date: Mon, 23 Dec 2019 05:16:22 +0000
Message-ID: <76171.c568358301@nixpkgs.nixlore.dev>
In-Reply-To: <76171@nixpkgs.nixlore.dev>
References: <76171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76171#issuecomment-568358301
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I still think linting when the values are in nix strings not as great.
> 
> Tbh I fully agree! This is more or less the middle-ground-solution. I thought that there are probably good reasons to use some linting, but I think that there's no point to use this when actively working on a test.
> 
> As this is IMHO an improvement over the current situation - is there anything that keeps this from merging? :)


It's a nice middle-ground improvement. Though, it's a bit funny. Our testing function has an argument to disable a linter, it's unexpected. That being said, I'm going to merge it :smile:
