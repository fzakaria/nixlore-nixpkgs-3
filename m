From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dipy: init at 1.1.1
Date: Wed, 25 Mar 2020 18:27:26 +0000
Message-ID: <83359.rc398077852@nixpkgs.nixlore.dev>
In-Reply-To: <83359.rc398070256@nixpkgs.nixlore.dev>
References: <83359@nixpkgs.nixlore.dev> <83359.rc398070256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83359#discussion_r398077852
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dipy/default.nix b/pkgs/development/python-modules/dipy/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "dipy";
> +  version = "1.1.1";
> +
> +  disabled = isPy27;
> +
> +  src = fetchFromGitHub {
> +    owner  = "nipy";

Changed.
