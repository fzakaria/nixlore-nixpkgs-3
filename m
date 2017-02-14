From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix byobu, closes #14443
Date: Tue, 14 Feb 2017 11:40:49 +0000
Message-ID: <22774.c279685291@nixpkgs.nixlore.dev>
In-Reply-To: <22774@nixpkgs.nixlore.dev>
References: <22774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22774#issuecomment-279685291
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin no

@ryantm use `python.withPackages` or else `--set PYTHONPATH`. If you use `--prefix` the program will be vulnerable for impurities.

I think we already have newt, pkgs/development/libraries/newt/default.nix
