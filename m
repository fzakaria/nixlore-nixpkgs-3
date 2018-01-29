From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulp: init at 1.6.0
Date: Mon, 29 Jan 2018 14:07:27 +0000
Message-ID: <34382.rc164439670@nixpkgs.nixlore.dev>
In-Reply-To: <34382.patch.04b45828c671@nixpkgs.nixlore.dev>
References: <34382@nixpkgs.nixlore.dev> <34382.patch.04b45828c671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34382#discussion_r164439670
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pulp/default.nix b/pkgs/development/python-modules/pulp/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  # only one test that requires an extra
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/coin-or/pulp;
> +    description = "PuLP is an LP modeler written in python";
> +    license = licenses.mit;

Will you maintain this expression?
