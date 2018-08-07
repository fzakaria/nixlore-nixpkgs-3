From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] New dask-jobqueue 0.3.0, docrep 0.2.3. Updated distributed 1.15.1 -> 1.22.1
Date: Tue, 07 Aug 2018 21:46:32 +0000
Message-ID: <44637.rc208396154@nixpkgs.nixlore.dev>
In-Reply-To: <44637.patch.5ee3758b64e3@nixpkgs.nixlore.dev>
References: <44637@nixpkgs.nixlore.dev> <44637.patch.5ee3758b64e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44637#discussion_r208396154
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dask-jobqueue/default.nix b/pkgs/development/python-modules/dask-jobqueue/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  doCheck = false;
> +
> +  meta = {
> +    description = "Easy deployment of Dask Distributed on job queuing systems such as PBS, Slurm, or SGE.*";
> +    homepage = https://github.com/dask/dask-jobqueue;
> +    license = lib.licenses.bsd3;
> +  };
> +}

final \n
