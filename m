From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mergerfs: init at 2.16.1
Date: Wed, 28 Sep 2016 20:27:22 +0000
Message-ID: <19036.rc81009280@nixpkgs.nixlore.dev>
In-Reply-To: <19036.rc80935044@nixpkgs.nixlore.dev>
References: <19036@nixpkgs.nixlore.dev> <19036.rc80935044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19036#discussion_r81009280
X-GitHub-Login: dezgeg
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

There really isn't one, except I think `description` is first in 90% of cases.
