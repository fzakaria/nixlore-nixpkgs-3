From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add/Update python packages
Date: Fri, 19 Jul 2019 07:02:08 +0000
Message-ID: <64962.rc305224725@nixpkgs.nixlore.dev>
In-Reply-To: <64962.patch.e31dff1d926c@nixpkgs.nixlore.dev>
References: <64962@nixpkgs.nixlore.dev> <64962.patch.e31dff1d926c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64962#discussion_r305224725
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/timezonefinder/default.nix b/pkgs/development/python-modules/timezonefinder/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  version = "4.1.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "18wn6k9is4kh5ijglmvb7g0xxpjxf8qdr4kddbzw1ra30f55as85";
> +  };
> +
> +  buildInputs = [

wrong input type
