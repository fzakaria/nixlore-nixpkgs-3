From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.gi-pangocairo fails to build
Date: Sun, 05 Feb 2017 22:22:01 +0000
Message-ID: <21993.c277554776@nixpkgs.nixlore.dev>
In-Reply-To: <21993@nixpkgs.nixlore.dev>
References: <21993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21993#issuecomment-277554776
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you don't like using lenses, then you can also define:

    pkgConfigs = Set.fromList ["system-bar = pkgs.bar", "system-bar = pkgs.bar"]

It's the same thing and probably more readable than my first attempt.
