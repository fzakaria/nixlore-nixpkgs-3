From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ablog: init at 0.8.4
Date: Fri, 12 May 2017 13:08:31 +0000
Message-ID: <25732.rc116223941@nixpkgs.nixlore.dev>
In-Reply-To: <25732.patch.cbbb1e345164@nixpkgs.nixlore.dev>
References: <25732@nixpkgs.nixlore.dev> <25732.patch.cbbb1e345164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25732#discussion_r116223941
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -363,6 +363,28 @@ in {
> [...]
> +
> +    # Tests not distributed
> +    doCheck = false;
> +
> +    meta = {
> +      description = "A Sphinx extension that converts any documentation or personal website project into a full-fledged blog.";
> +      license = licenses.mit;
> +      homepage = http://ablog.readthedocs.org/;

are you going to maintain this package?
