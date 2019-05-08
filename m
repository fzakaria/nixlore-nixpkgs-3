From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.macropy: init at 1.10b2
Date: Wed, 08 May 2019 15:01:24 +0000
Message-ID: <61094.c490522309@nixpkgs.nixlore.dev>
In-Reply-To: <61094@nixpkgs.nixlore.dev>
References: <61094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61094#issuecomment-490522309
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace I created an issue on macropy for a stable python 3 release. Also I have added support for extras. nix review passes

Result of `nix-review pr 61094` [1](https://github.com/Mic92/nix-review)

  3 package were build:
- python27Packages.pyxl3
  - python37Packages.macropy
  - python37Packages.pyxl3
