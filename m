From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stripPrefix logic in nixpkgs/nixos/doc/manual/default.nix doesn't properly handle symlinks in NIX_PATH
Date: Fri, 13 Jun 2014 05:45:51 +0000
Message-ID: <1459.c45977810@nixpkgs.nixlore.dev>
In-Reply-To: <1459@nixpkgs.nixlore.dev>
References: <1459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1459#issuecomment-45977810
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed on vanilla Ubuntu 14.04 and Nix 1.7 using `nixops/maintainers/build-virtualbox-image.sh` script.
