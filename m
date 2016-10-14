From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchdata and fetchmulti
Date: Fri, 14 Oct 2016 12:12:32 +0000
Message-ID: <19540.rc83409958@nixpkgs.nixlore.dev>
In-Reply-To: <19540.patch.b4afb21e61b5@nixpkgs.nixlore.dev>
References: <19540@nixpkgs.nixlore.dev> <19540.patch.b4afb21e61b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19540#discussion_r83409958
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchdata/default.nix b/pkgs/build-support/fetchdata/default.nix
> @@ -0,0 +1,36 @@
> +{ fetchers }:
> +
> +# One fetcher to rule them all.
> +#
> +# The input should only be pure nix data, no functions.

-> `no function calls`.
