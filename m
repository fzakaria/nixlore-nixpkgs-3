From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mergerfs: init at 2.16.1
Date: Wed, 28 Sep 2016 20:19:12 +0000
Message-ID: <19036.rc81007758@nixpkgs.nixlore.dev>
In-Reply-To: <19036.rc80935044@nixpkgs.nixlore.dev>
References: <19036@nixpkgs.nixlore.dev> <19036.rc80935044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19036#discussion_r81007758
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/mergerfs/default.nix b/pkgs/tools/filesystems/mergerfs/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +
> +  meta = {
> +    homepage = https://github.com/trapexit/mergerfs;
> +    description = "A FUSE based union filesystem";
> +    license = stdenv.lib.licenses.isc;
> +    maintainers = [ stdenv.lib.maintainers.makefu ];
> +  };

updated, is there a common denominator on how to sort meta fields? like description,homepage,license,maintainers or something?
