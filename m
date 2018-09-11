From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.block-io: init at 1.1.8
Date: Tue, 11 Sep 2018 13:00:01 +0000
Message-ID: <42619.rc216658854@nixpkgs.nixlore.dev>
In-Reply-To: <42619.rc216651170@nixpkgs.nixlore.dev>
References: <42619@nixpkgs.nixlore.dev> <42619.rc216651170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42619#discussion_r216658854
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/base58/default.nix b/pkgs/development/python-modules/base58/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "base58";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "keis";
> +    repo = "base58";
> +    rev = "871dbe14fe8e9675ef262a5e06fbf3874562a28c";

Is it a good practice ? While checking on a few existing derivations I figured this was standard.
