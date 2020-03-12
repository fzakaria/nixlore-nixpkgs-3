From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/graphite: delete.
Date: Thu, 12 Mar 2020 04:03:55 +0000
Message-ID: <82371.c597995323@nixpkgs.nixlore.dev>
In-Reply-To: <82371@nixpkgs.nixlore.dev>
References: <82371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82371#issuecomment-597995323
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to see the removed attributes being replaced with `throw`s with a decent error message (probably in `pkgs/top-level/alias.nix`), and a `mkRemovedOptionModule` in `nixos/modules/rename.nix` for the module.
