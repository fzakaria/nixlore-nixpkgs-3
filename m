From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: make it easy to apply kernel patches
Date: Thu, 11 Aug 2016 19:41:05 +0000
Message-ID: <15095.c239268947@nixpkgs.nixlore.dev>
In-Reply-To: <15095@nixpkgs.nixlore.dev>
References: <15095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15095#issuecomment-239268947
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cstrahan +1 for doing this. I'm [working on a package that depends on kernel outside nixpkgs](https://github.com/snabblab/snabblab-nixos/blob/master/pkgs/default.nix) and currently it's hard to extend `linuxPackages_*`. 

+1 for renaming `override` to `extend` and documenting it also in https://github.com/NixOS/nixpkgs/blob/master/doc/functions.xml
