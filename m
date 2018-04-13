From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.fpylll: init at 0.3.0dev
Date: Fri, 13 Apr 2018 16:22:56 +0000
Message-ID: <38790.rc181440769@nixpkgs.nixlore.dev>
In-Reply-To: <38790.rc181432417@nixpkgs.nixlore.dev>
References: <38790@nixpkgs.nixlore.dev> <38790.rc181432417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38790#discussion_r181440769
X-GitHub-Login: timokau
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

Oh, I only checked the `LICENSE` file.
