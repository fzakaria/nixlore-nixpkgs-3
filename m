From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pySMART_smartx: init at 0.3.10
Date: Tue, 15 Oct 2019 18:10:54 +0000
Message-ID: <70927.rc335101710@nixpkgs.nixlore.dev>
In-Reply-To: <70927.patch.9546fa2aa83e@nixpkgs.nixlore.dev>
References: <70927@nixpkgs.nixlore.dev> <70927.patch.9546fa2aa83e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70927#discussion_r335101710
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pySMART_smartx/default.nix b/pkgs/development/python-modules/pySMART_smartx/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pySMART.smartx";
> +  version = "0.3.10";
> +
> +  src = fetchPypi {
> +    inherit pname version;

and here `pname = "pySMART.smartx"`;
