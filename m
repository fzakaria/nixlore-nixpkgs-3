From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toml: init at 0.9.4
Date: Tue, 20 Mar 2018 17:39:43 +0000
Message-ID: <37469.rc175860461@nixpkgs.nixlore.dev>
In-Reply-To: <37469.patch.61e9bb0ed91e@nixpkgs.nixlore.dev>
References: <37469@nixpkgs.nixlore.dev> <37469.patch.61e9bb0ed91e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37469#discussion_r175860461
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/toml/default.nix b/pkgs/development/python-modules/toml/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +    sha256 = "0bdbpbip67wdm6c7xwc6mmbmskyradj4cdxn1iibj4fcx1nbv1lf";
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = "a Python library for parsing and creating TOML";
> +    homepage = "https://github.com/uiri/toml";
> +    license = licenses.mit;
> +    platforms = platforms.all;

should be removed
