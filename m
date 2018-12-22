From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python: init easywatch and staticjinja
Date: Sat, 22 Dec 2018 09:38:09 +0000
Message-ID: <52637.rc243731874@nixpkgs.nixlore.dev>
In-Reply-To: <52637.rc243664569@nixpkgs.nixlore.dev>
References: <52637@nixpkgs.nixlore.dev> <52637.rc243664569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52637#discussion_r243731874
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/staticjinja/default.nix b/pkgs/development/python-modules/staticjinja/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  pname = "staticjinja";
> +  version = "0.3.4";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1mxv7yy35657mfxx9xhbzihh10m5lb29fmscfh9q455zd4ikr032";
> +  };
> +

And add a comment with the reason.
