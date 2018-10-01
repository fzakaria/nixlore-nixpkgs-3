From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue for partitioning instructions issues
Date: Mon, 01 Oct 2018 17:20:11 +0000
Message-ID: <47602.c425990243@nixpkgs.nixlore.dev>
In-Reply-To: <47602@nixpkgs.nixlore.dev>
References: <47602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47602#issuecomment-425990243
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`parted` is already in the closure https://github.com/NixOS/nixpkgs/blob/83fd9785f65b8fd4cbaa146270f90b2a0d74b5f3/nixos/modules/profiles/base.nix#L15 so we should probably just switch to that anyway, then we don't need to have janky comments describing what the terse commands do.
