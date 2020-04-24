From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] remarkable-mouse: init at 5.2.1
Date: Fri, 24 Apr 2020 12:04:04 +0000
Message-ID: <85899.rc414522692@nixpkgs.nixlore.dev>
In-Reply-To: <85899.patch.b772cd3a0ca5@nixpkgs.nixlore.dev>
References: <85899@nixpkgs.nixlore.dev> <85899.patch.b772cd3a0ca5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85899#discussion_r414522692
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/setuptools-lint/default.nix b/pkgs/development/python-modules/setuptools-lint/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +    sha256 = "16a1ac5n7k7sx15cnk03gw3fmslab3a7m74dc45rgpldgiff3577";
> +  };
> +
> +  propagatedBuildInputs = [ pylint ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Package to expose pylint as a lint command into setup.py";
> +    homepage = "https://github.com/johnnoone/setuptools-pylint";

`platforms` is missing.
