From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tablib: fix build
Date: Sat, 17 Mar 2018 14:15:48 +0000
Message-ID: <37247.rc175259312@nixpkgs.nixlore.dev>
In-Reply-To: <37247.patch.4a0c0401b53d@nixpkgs.nixlore.dev>
References: <37247@nixpkgs.nixlore.dev> <37247.patch.4a0c0401b53d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37247#discussion_r175259312
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tablib/default.nix b/pkgs/development/python-modules/tablib/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +      sha256 = "0lbbl871zdn5vpgqyjkil0c2ap3b5hz19rmihhyvrx7m4mlh1aij";
> +    })
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Tablib: format-agnostic tabular dataset library";
> +    homepage = http://python-tablib.org;
> +  };

Please add the correct license.
