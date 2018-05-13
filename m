From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] truffleHog: init at 2.0.91
Date: Sun, 13 May 2018 08:59:52 +0000
Message-ID: <40391.rc187793513@nixpkgs.nixlore.dev>
In-Reply-To: <40391.patch.68573a61a932@nixpkgs.nixlore.dev>
References: <40391@nixpkgs.nixlore.dev> <40391.patch.68573a61a932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40391#discussion_r187793513
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/smmap/default.nix b/pkgs/development/python-modules/smmap/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    description = "A pure python implementation of a sliding window memory map manager";
> +    homepage = https://github.com/gitpython-developers/smmap;
> +    maintainers = [ ];
> +    license = lib.licenses.bsd3;
> +  };
> +}
> +
> +# smmap2 = buildPythonPackage rec {

old, needs to be removed
