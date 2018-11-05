From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.{system,localSystem,crossSystem} *values* are useless
Date: Mon, 05 Nov 2018 21:13:34 +0000
Message-ID: <49765.c436037019@nixpkgs.nixlore.dev>
In-Reply-To: <49765@nixpkgs.nixlore.dev>
References: <49765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49765#issuecomment-436037019
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It shouldn't in NixOS modules unless something very weird is going on. You have to use the final "pkgs" - not config.nipkgs.pkgs though.

I've found a couple usages of localSystem but it seems pretty rare (dysnomia and containers). Were there any others?
