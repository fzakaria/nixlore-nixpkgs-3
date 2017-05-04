From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.PyLD: init at 0.7.2
Date: Thu, 04 May 2017 18:29:58 +0000
Message-ID: <25486.rc114854805@nixpkgs.nixlore.dev>
In-Reply-To: <25486.patch.10abea9eccea@nixpkgs.nixlore.dev>
References: <25486@nixpkgs.nixlore.dev> <25486.patch.10abea9eccea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25486#discussion_r114854805
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/PyLD/default.nix b/pkgs/development/python-modules/PyLD/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "digitalbazaar";
> +    repo = "pyld";
> +    rev = "652473f828e9a396d4c1db9addbd294fb7db1797";
> +    sha256 = "1bmpz4s6j7by6l45wwxy7dn7hmrhxc26kbx2hbfy41x29vbjg6j9";
> +  };
> +
> +  inherit json-ld normalization;

no need for this
