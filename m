From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.parsy: init at 1.2.0
Date: Mon, 16 Jul 2018 21:47:59 +0000
Message-ID: <43631.rc202835380@nixpkgs.nixlore.dev>
In-Reply-To: <43631.patch.2977fb19caba@nixpkgs.nixlore.dev>
References: <43631@nixpkgs.nixlore.dev> <43631.patch.2977fb19caba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43631#discussion_r202835380
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/parsy/default.nix b/pkgs/development/python-modules/parsy/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  checkPhase = ''
> +    py.test test/
> +  '';
> +
> +  disabled = pythonOlder "3.4";
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/python-parsy/parsy";

no quotes
