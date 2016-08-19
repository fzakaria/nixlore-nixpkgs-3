From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.asciinema: init at 1.3.0
Date: Fri, 19 Aug 2016 10:26:16 +0000
Message-ID: <17807.c240983628@nixpkgs.nixlore.dev>
In-Reply-To: <17807@nixpkgs.nixlore.dev>
References: <17807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17807#issuecomment-240983628
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed. Now that I checked what this package actually is, I would say the expression doesn't belong in `python-packages.nix` but should instead be where the older version is.

edit: and use `buildPythonPackage`
