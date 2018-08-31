From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Fri, 31 Aug 2018 05:37:36 +0000
Message-ID: <44086.rc214248163@nixpkgs.nixlore.dev>
In-Reply-To: <44086.patch.5e3e440a60ae@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev> <44086.patch.5e3e440a60ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#discussion_r214248163
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-dotenv/default.nix b/pkgs/development/python-modules/python-dotenv/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +  version = "0.8.2";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1mc901wfxd0sxw0baqcb08dh66waarkfcx4r009ic4apa8c3d5sh";
> +  };
> +
> +  doCheck = false;

Why are the tests disabled? Please include a comment.
