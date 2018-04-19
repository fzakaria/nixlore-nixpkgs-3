From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dataclasses: init at 0.5
Date: Thu, 19 Apr 2018 15:13:31 +0000
Message-ID: <39158.rc182782741@nixpkgs.nixlore.dev>
In-Reply-To: <39158.patch.2dbde855ebd3@nixpkgs.nixlore.dev>
References: <39158@nixpkgs.nixlore.dev> <39158.patch.2dbde855ebd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39158#discussion_r182782741
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dataclasses/default.nix b/pkgs/development/python-modules/dataclasses/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +    inherit pname version;
> +    sha256 = "07lgn1k56sqpw7yfzv5a6mwshsgaipjawflgyr6lrkryjl64481z";
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = "An implementation of PEP 557: Data Classes";
> +    homepage = "https://github.com/ericvsmith/dataclasses";
> +    license = licenses.asl2;

asl20
