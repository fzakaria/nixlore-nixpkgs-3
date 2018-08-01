From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite: 1.0.2 -> 1.1.3 & moved dependencies to python-modules
Date: Wed, 01 Aug 2018 06:45:59 +0000
Message-ID: <44276.c409467591@nixpkgs.nixlore.dev>
In-Reply-To: <44276@nixpkgs.nixlore.dev>
References: <44276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44276#issuecomment-409467591
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no need to add packages manually. It's applied to all packages in `pkgs/development/python-modules`. You'll find it here: https://github.com/NixOS/nixpkgs/blob/master/maintainers/scripts/update-python-libraries
