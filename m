From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.imgaug: init at 0.2.6
Date: Sat, 21 Jul 2018 09:06:39 +0000
Message-ID: <43720.rc204206584@nixpkgs.nixlore.dev>
In-Reply-To: <43720.patch.cd38c557a0d7@nixpkgs.nixlore.dev>
References: <43720@nixpkgs.nixlore.dev> <43720.patch.cd38c557a0d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43720#discussion_r204206584
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imgaug/default.nix b/pkgs/development/python-modules/imgaug/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  version = "0.2.6";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1wy8ydkqq0jrwxwdv04q89n3gwsr9pjaspsbw26ipg5a5lnhb9c2";
> +  };
> +
> +  buildInputs = [ dask ];

as I mentioned in another PR, this needs to be removed
