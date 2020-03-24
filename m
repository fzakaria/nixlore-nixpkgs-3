From: "Rakesh4G" <Rakesh4G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.morphys: init at 1.0
Date: Tue, 24 Mar 2020 07:39:47 +0000
Message-ID: <83202.rc396951081@nixpkgs.nixlore.dev>
In-Reply-To: <83202.rc396614807@nixpkgs.nixlore.dev>
References: <83202@nixpkgs.nixlore.dev> <83202.rc396614807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83202#discussion_r396951081
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/morphys/default.nix b/pkgs/development/python-modules/morphys/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  pname = "morphys";
> +  version = "1.0";
> +  format = "wheel";
> +
> +  src = fetchPypi {
> +    inherit pname version format;
> +    sha256 = "76d6dbaa4d65f597e59d332c81da786d83e4669387b9b2a750cfec74e7beec20";
> +  };

done.
