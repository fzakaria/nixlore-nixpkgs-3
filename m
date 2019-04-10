From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tahoe-lafs: 1.13.0 -> unstable-2019-04-08
Date: Wed, 10 Apr 2019 13:41:29 +0000
Message-ID: <59258.rc273964879@nixpkgs.nixlore.dev>
In-Reply-To: <59258.patch.def4f044c93c@nixpkgs.nixlore.dev>
References: <59258@nixpkgs.nixlore.dev> <59258.patch.def4f044c93c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59258#discussion_r273964879
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/p2p/tahoe-lafs/default.nix b/pkgs/tools/networking/p2p/tahoe-lafs/default.nix
> @@ -1,65 +1,60 @@
> [...]
> -  src = fetchurl {
> -    url = "https://tahoe-lafs.org/downloads/tahoe-lafs-${version}.tar.bz2";
> -    sha256 = "11pfz9yyy6qkkyi0kskxlbn2drfppx6yawqyv4kpkrkj4q7x5m42";
> +  src = fetchFromGitHub {
> +    owner = "tahoe-lafs";
> +    repo = "tahoe-lafs";
> +    rev = "325c522d7c73065e3f7e10518a9785b822d1405a";
> +    sha256 = "0000000000000000000000000000000000000000000000000000";

??
