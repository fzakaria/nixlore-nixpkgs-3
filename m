From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irods: init at 4.2.0
Date: Tue, 08 Nov 2016 14:18:11 +0000
Message-ID: <19898.rc86996249@nixpkgs.nixlore.dev>
In-Reply-To: <19898.rc86124674@nixpkgs.nixlore.dev>
References: <19898@nixpkgs.nixlore.dev> <19898.rc86124674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19898#discussion_r86996249
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/irods/default.nix b/pkgs/tools/filesystems/irods/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +        This package provides the servers and libraries.'';
> +    };
> +  });
> +
> +
> +  # icommands (CLI) package, depends on the irods package
> +  irods-icommands = stdenv.mkDerivation (common // rec {
> +     version = "git-2016-10-24";

I think that we'll wait for the release or irods 4.2 and fix this soon...
