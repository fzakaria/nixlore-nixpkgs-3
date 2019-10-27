From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] deeptools: init at 3.3.1
Date: Sun, 27 Oct 2019 11:12:19 +0000
Message-ID: <70995.rc339337070@nixpkgs.nixlore.dev>
In-Reply-To: <70995.patch.3ba856b5f866@nixpkgs.nixlore.dev>
References: <70995@nixpkgs.nixlore.dev> <70995.patch.3ba856b5f866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70995#discussion_r339337070
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deeptoolsintervals/default.nix b/pkgs/development/python-modules/deeptoolsintervals/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +buildPythonPackage rec {
> +
> +  pname = "deeptoolsintervals";
> +  version = "0.1.9";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    extension = "tar.gz";

this is the default
