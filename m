From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pagmo2, pythonPackages.pygmo fixes
Date: Tue, 18 Dec 2018 15:08:15 +0000
Message-ID: <51959.rc242573620@nixpkgs.nixlore.dev>
In-Reply-To: <51959.patch.19d077a157ca@nixpkgs.nixlore.dev>
References: <51959@nixpkgs.nixlore.dev> <51959.patch.19d077a157ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51959#discussion_r242573620
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygmo/default.nix b/pkgs/development/python-modules/pygmo/default.nix
> @@ -11,38 +11,44 @@
>  , cloudpickle
>  , ipyparallel
>  , numba
> +, python
>  }:

You should remove `cmake` from above here.
