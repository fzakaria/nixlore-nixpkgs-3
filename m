From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.isort: 4.2.5 -> 4.3.4
Date: Thu, 19 Apr 2018 15:12:42 +0000
Message-ID: <36426.c382773493@nixpkgs.nixlore.dev>
In-Reply-To: <36426@nixpkgs.nixlore.dev>
References: <36426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36426#issuecomment-382773493
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@couchemar the expression can be moved to `pkgs/development/python-modules/isort/default.nix` and then then called from `python-packages.nix` with `callPackage`.
