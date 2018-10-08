From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dpath: init at 1.4.2
Date: Mon, 08 Oct 2018 16:57:27 +0000
Message-ID: <47887.rc223433595@nixpkgs.nixlore.dev>
In-Reply-To: <47887.rc223217634@nixpkgs.nixlore.dev>
References: <47887@nixpkgs.nixlore.dev> <47887.rc223217634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47887#discussion_r223433595
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dpath/default.nix b/pkgs/development/python-modules/dpath/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/akesterson/dpath-python;
> +    license = licenses.mit;
> +    description = "A python library for accessing and searching dictionaries via /slashed/paths ala xpath";
> +
> +    maintainers = maintainers.mmlb;

done, and all checks are now green
