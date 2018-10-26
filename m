From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.09] flatpak: 1.0.2 -> 1.0.4 (cherry-picked from master)
Date: Fri, 26 Oct 2018 14:17:28 +0000
Message-ID: <49117.c433423185@nixpkgs.nixlore.dev>
In-Reply-To: <49117@nixpkgs.nixlore.dev>
References: <49117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49117#issuecomment-433423185
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did
```console
$ nix-build nixos/release.nix -A tests.flatpak.x86_64-linux
$ nix-build nixos/release.nix -A tests.xdg-desktop-portal.x86_64-linux
```
as suggested in [this comment](https://github.com/NixOS/nixpkgs/pull/47515#issuecomment-425724924).  The tests seem to have passed.
