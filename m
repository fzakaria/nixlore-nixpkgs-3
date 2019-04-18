From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ship usual Python packages with QGIS
Date: Thu, 18 Apr 2019 20:14:32 +0000
Message-ID: <59842.c484673016@nixpkgs.nixlore.dev>
In-Reply-To: <59842@nixpkgs.nixlore.dev>
References: <59842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59842#issuecomment-484673016
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`qgisLight` could be what you are looking for.

I have absolutely no reason to keep qgis as it is now with little dependencies. It is enough for my needs (or if not, I just use the `extraPythonPackages`), but I admin I do not rely on the plugins from QGIS.

I’ll make the modification probably somewhere next week (I’ll be mostly away from my computer for the long week end to come).
