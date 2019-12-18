From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.colorgram: init at 1.2.0
Date: Wed, 18 Dec 2019 22:24:52 +0000
Message-ID: <75896.rc359599825@nixpkgs.nixlore.dev>
In-Reply-To: <75896.patch.368196ccebe5@nixpkgs.nixlore.dev>
References: <75896@nixpkgs.nixlore.dev> <75896.patch.368196ccebe5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75896#discussion_r359599825
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colorgram/default.nix b/pkgs/development/python-modules/colorgram/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [ pillow ];
> +
> +  meta = with stdenv.lib; {
> +    description = "A Python module for extracting colors from images. Get a palette of any picture!";
> +    homepage = https://github.com/obskyr/colorgram.py;
> +    license = licenses.mit;

would you mind adding yourself as maintainer?
