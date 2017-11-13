From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add basic ZFS tests
Date: Mon, 13 Nov 2017 19:08:14 +0000
Message-ID: <31618.rc150635098@nixpkgs.nixlore.dev>
In-Reply-To: <31618@nixpkgs.nixlore.dev>
References: <31618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31618#discussion_r150635098
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/zfs/default.nix b/nixos/tests/zfs/default.nix
> @@ -0,0 +1,7 @@
> +{
> +  lts_stable = import ./lts_stable.nix { };
> +  lts_unstable = import ./lts_unstable.nix { };

LTS might be redundant. We will most likely see the bug first in `latest`.
