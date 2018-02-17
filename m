From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.dkimpy: 0.6.2 -> 0.7.1
Date: Sat, 17 Feb 2018 11:17:03 +0000
Message-ID: <34980.rc168919262@nixpkgs.nixlore.dev>
In-Reply-To: <34980.rc168731238@nixpkgs.nixlore.dev>
References: <34980@nixpkgs.nixlore.dev> <34980.rc168731238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34980#discussion_r168919262
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/authres/default.nix b/pkgs/development/python-modules/authres/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  version = "${majorversion}.${minorversion}";
> +
> +  src = fetchurl {
> +    url = "https://launchpad.net/authentication-results-python/${majorversion}/${majorversion}.${minorversion}/+download/${pname}-${version}.tar.gz";
> +    sha256 = "1crdff9wa4cma6p4a6ldiffa6c3awxafnv4d207h6z6msc3jb868";
> +  };
> +
> +  buildInputs = [ pytest ];

I had not come across that, but that is completely logical.
