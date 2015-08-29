From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] ipython: 3.2 -> 4.0
Date: Sat, 29 Aug 2015 08:40:51 +0000
Message-ID: <9254.c135962448@nixpkgs.nixlore.dev>
In-Reply-To: <9254@nixpkgs.nixlore.dev>
References: <9254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9254#issuecomment-135962448
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built locally with `nix-shell -I nixpkgs=. -p XXPackages.notebook XXPackages.qtconsole` for all Python versions. Ran `jupyter notebook` and `jupyter qtconsole` successfully in all cases. I didn't use nox-review wip.

It would be nice to have this merged as soon as possible before anything breaks it again.
