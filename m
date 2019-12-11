From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.caiman: init at 1.6.4
Date: Wed, 11 Dec 2019 08:19:45 +0000
Message-ID: <75482.rc356453423@nixpkgs.nixlore.dev>
In-Reply-To: <75482.patch.7ad9d5e9ddf0@nixpkgs.nixlore.dev>
References: <75482@nixpkgs.nixlore.dev> <75482.patch.7ad9d5e9ddf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75482#discussion_r356453423
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/peakutils/default.nix b/pkgs/development/python-modules/peakutils/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    propagatedBuildInputs = [
> +      numpy
> +      scipy
> +      pandas
> +    ];
> +
> +  # https://bitbucket.org/lucashnegri/peakutils/issues/36/exp-not-found
> +  doCheck = false;

please try to run as many tests as possible, should have some unit tests
