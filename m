From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.dkimpy: 0.6.2 -> 0.7.1
Date: Tue, 20 Mar 2018 21:48:12 +0000
Message-ID: <34980.rc175933726@nixpkgs.nixlore.dev>
In-Reply-To: <34980.rc175471179@nixpkgs.nixlore.dev>
References: <34980@nixpkgs.nixlore.dev> <34980.rc175471179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34980#discussion_r175933726
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/authres/default.nix b/pkgs/development/python-modules/authres/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  version = "1.1.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1mcllhrwr23hwa2jn3m15k29ks1205ymwafjzchh8ma664hnzv6v";
> +  };
> +
> +  checkInputs = [ pytest ];

I tried, but the checks are WIP.  I cannot see how they should currently work. I suggest leaving as is.
