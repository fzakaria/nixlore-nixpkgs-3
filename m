From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nixpkgs-pytools: init at 1.0.0
Date: Wed, 10 Apr 2019 21:48:06 +0000
Message-ID: <59279.r225236444@nixpkgs.nixlore.dev>
In-Reply-To: <59279@nixpkgs.nixlore.dev>
References: <59279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59279#pullrequestreview-225236444
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

add `python3.pkgs.nixpkgs-pytools` to `top-level/default.nix` as well as this is more a cli tool than a python library.

Running `$(nix-build -A python3.pkgs.nixpkgs-pytools)/bin/python-package-init nixpkgs-pytools --version 1.0.0` results in https://gist.github.com/makefu/91f34bbf91c7cc9a52b47a8eb87cb294 which is damn close to this PR (a good thing!)

Changelog can be found at https://github.com/nix-community/nixpkgs-pytools/blob/master/CHANGELOG.md
