From: "wd15" <wd15@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.rope: disable for Python>=3.8
Date: Fri, 20 Mar 2020 17:08:51 +0000
Message-ID: <83009.c601812358@nixpkgs.nixlore.dev>
In-Reply-To: <83009@nixpkgs.nixlore.dev>
References: <83009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83009#issuecomment-601812358
X-GitHub-Login: wd15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it's as at [0.16 now](https://github.com/python-rope/rope/releases). Why not update?

Edit: this is for ZHF so understand why no version bump

Result of `nixpkgs-review pr 83009` [1](https://github.com/Mic92/nixpkgs-review)

  9 package marked as broken and skipped:
- linuxPackages_hardkernel_4_14.r8125
  - linuxPackages_hardkernel_4_14.r8168
  - python38Packages.nixpkgs-pytools
  - python38Packages.pyls-isort
  - python38Packages.pyls-mypy
  - python38Packages.python-language-server
  - python38Packages.spyder
  - python38Packages.spyder_3
  - qes
