From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.hyperlink: init at 17.3.0
Date: Tue, 15 Aug 2017 10:39:57 +0000
Message-ID: <28287.rc133161250@nixpkgs.nixlore.dev>
In-Reply-To: <28287.patch.43f588ba1780@nixpkgs.nixlore.dev>
References: <28287@nixpkgs.nixlore.dev> <28287.patch.43f588ba1780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28287#discussion_r133161250
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hyperlink/default.nix b/pkgs/development/python-modules/hyperlink/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  version = "17.3.0";
> +
> +  src = fetchurl {
> +    url = "mirror://pypi/h/hyperlink/${name}.tar.gz";
> +    sha256 = "06mgnxwjzx8hv34bifc7jvgxz21ixhk5s6xy2kd84hdrlbfvpbfx";
> +  };
> +
> +  buildInputs = [ pytest ];

checkInputs
