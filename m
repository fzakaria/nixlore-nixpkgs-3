From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.docx2txt: init at 0.6
Date: Thu, 17 Nov 2016 08:31:09 +0000
Message-ID: <20431.rc88405884@nixpkgs.nixlore.dev>
In-Reply-To: <20431.patch.9f3ee2f75f95@nixpkgs.nixlore.dev>
References: <20431@nixpkgs.nixlore.dev> <20431.patch.9f3ee2f75f95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20431#discussion_r88405884
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6227,6 +6227,27 @@ in {
> [...]
> +    version = "0.6";
> +
> +    src = pkgs.fetchurl {
> +      url = "mirror://pypi/d/${pname}/${name}.tar.gz";
> +      sha256 = "0f0kzs5mnphjnv6g21xfsjaj8fs9mgs6s849qnpq7r65fijhqx14";
> +    };
> +
> +     propagatedBuildInputs = with self; [];

no need for this line here
