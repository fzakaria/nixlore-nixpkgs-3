From: "Rakesh4G" <Rakesh4G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.labelbox: init at 2.1
Date: Fri, 13 Sep 2019 11:15:09 +0000
Message-ID: <68097.rc324145881@nixpkgs.nixlore.dev>
In-Reply-To: <68097.rc323843839@nixpkgs.nixlore.dev>
References: <68097@nixpkgs.nixlore.dev> <68097.rc323843839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68097#discussion_r324145881
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/labelbox/default.nix b/pkgs/development/python-modules/labelbox/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +, pytest
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "labelbox";
> +  version = "2.0.1";
> +
> +  src = fetchgit {

Updated as per suggestion.
