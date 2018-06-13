From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: add some more related packages
Date: Wed, 13 Jun 2018 21:04:47 +0000
Message-ID: <41764.c397086408@nixpkgs.nixlore.dev>
In-Reply-To: <41764@nixpkgs.nixlore.dev>
References: <41764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41764#issuecomment-397086408
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It being there for some time means nobody cares to complain, and I try to avoid making judgement calls on controversial NixOS changes.

`nix-env` searches by name, true, and this is a problem more than a solution. I mean, when I gave Nix to someone who does not want to learn it well. I gave it with a script that does both installation and removal by attribute path because name-addressing of packages is just too expensive and also sometimes confusing.

My idea of a perfect NixOS manual says that the text of the manual doesn't change at all if you apply a lot of patchlevel bumps that all (magically) happen to be completely bacwards compatible.
