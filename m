From: "anna328p" <anna328p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vvvvvv: init at 2.3-git-2020-11-22
Date: Sun, 02 Feb 2020 23:39:09 +0000
Message-ID: <79068.c581190670@nixpkgs.nixlore.dev>
In-Reply-To: <79068@nixpkgs.nixlore.dev>
References: <79068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79068#issuecomment-581190670
X-GitHub-Login: anna328p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should there not be separate `pkgs.vvvvvvMakeAndPlay` and `pkgs.vvvvvvFull` attributes?

can't that be done in all-packages.nix?
```nix
vvvvvvFull = callPackage ../games/vvvvvv { fullGame = true };
```
