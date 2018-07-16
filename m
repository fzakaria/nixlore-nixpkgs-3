From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Cozy
Date: Mon, 16 Jul 2018 04:05:02 +0000
Message-ID: <43437.rc202570324@nixpkgs.nixlore.dev>
In-Reply-To: <43437.patch.ee903f23cdba@nixpkgs.nixlore.dev>
References: <43437@nixpkgs.nixlore.dev> <43437.patch.ee903f23cdba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43437#discussion_r202570324
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dictionaries/default.nix b/pkgs/development/python-modules/dictionaries/default.nix
> @@ -0,0 +1,16 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1jx2ph509sk4l7spslz16y8l6xn97d13nspn4ds2lxn5ward9ihy";
> +  };
> +
> +  meta = {
> +    description = "Dict implementations with attribute access";
> +    maintainers = [ lib.maintainers.MostAwesomeDude ];

Please add the license.
