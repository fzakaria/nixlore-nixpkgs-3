From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pysdl2: init at 0.9.6
Date: Fri, 30 Mar 2018 07:33:07 +0000
Message-ID: <36506.rc178246368@nixpkgs.nixlore.dev>
In-Reply-To: <36506.patch.ad399afd6f3a@nixpkgs.nixlore.dev>
References: <36506@nixpkgs.nixlore.dev> <36506.patch.ad399afd6f3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36506#discussion_r178246368
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysdl2/default.nix b/pkgs/development/python-modules/pysdl2/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "08r1v9wdq8pzds4g3sng2xgh1hlzfs2z7qgy5a6b0xrs96swlamm";
> +  };
> +
> +  # deliberately not in propagated build inputs; the user can decide
> +  # which library he/she wants to include.

they
