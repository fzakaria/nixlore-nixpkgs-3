From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.voltron: init at 0.1.7
Date: Sun, 25 Dec 2016 08:09:00 +0000
Message-ID: <21398.c269113843@nixpkgs.nixlore.dev>
In-Reply-To: <21398@nixpkgs.nixlore.dev>
References: <21398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21398#issuecomment-269113843
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then I have one more request (we don't have a guideline on this matter yet). Please put each expression in a `default.nix` in `pkgs/development/python-modules/` and call it from `python-packages.nix` like is done with several other packages (e.g. `setuptools`). We should slowly move to separate files since `python-packages.nix` becomes huge.
