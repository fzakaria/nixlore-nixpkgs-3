From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.fpylll: init at 0.3.0dev
Date: Fri, 13 Apr 2018 15:52:04 +0000
Message-ID: <38790.rc181432417@nixpkgs.nixlore.dev>
In-Reply-To: <38790.patch.633f6944434f@nixpkgs.nixlore.dev>
References: <38790@nixpkgs.nixlore.dev> <38790.patch.633f6944434f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38790#discussion_r181432417
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fpylll/default.nix b/pkgs/development/python-modules/fpylll/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    py.test
> +  '';
> +
> +  meta = {
> +    description = "A Python interface for fplll";
> +    homepage = https://github.com/fplll/fpylll;
> +    maintainers = with lib.maintainers; [ timokau ];
> +    license = lib.licenses.gpl2;

> fpylll is licensed under the GPLv2+

https://github.com/fplll/fpylll#attribution--license
