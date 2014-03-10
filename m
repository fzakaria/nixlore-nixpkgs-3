From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages: new pypi2nix implementation
Date: Mon, 10 Mar 2014 00:53:49 +0000
Message-ID: <1903.c37146049@nixpkgs.nixlore.dev>
In-Reply-To: <1903@nixpkgs.nixlore.dev>
References: <1903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1903#issuecomment-37146049
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Me, @iElectric and @garbas have discussed the problems that has to be additionaly solved and defined updated source format for generating. @garbas also came up with an append like solution, which would not require downloading of all packages from pypi when you are just adding a simple package and an update of all packages is not needed. Hopefully this will finished in a few weeks.
