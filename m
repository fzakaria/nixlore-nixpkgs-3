From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.fpylll: init at 0.3.0dev
Date: Thu, 12 Apr 2018 16:50:37 +0000
Message-ID: <38790.rc181149975@nixpkgs.nixlore.dev>
In-Reply-To: <38790.patch.633f6944434f@nixpkgs.nixlore.dev>
References: <38790@nixpkgs.nixlore.dev> <38790.patch.633f6944434f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38790#discussion_r181149975
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fpylll/default.nix b/pkgs/development/python-modules/fpylll/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [
> +    pkgconfig
> +  ];
> +
> +  meta = {
> +    description = "A Python interface for fpylll";

A Python interface for fplll
