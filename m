From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diceware: init at 0.9.3
Date: Mon, 26 Feb 2018 11:39:32 +0000
Message-ID: <35569.rc170565184@nixpkgs.nixlore.dev>
In-Reply-To: <35569.rc170564881@nixpkgs.nixlore.dev>
References: <35569@nixpkgs.nixlore.dev> <35569.rc170564881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35569#discussion_r170565184
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/diceware/default.nix b/pkgs/tools/security/diceware/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +with pythonPackages;
> +
> +buildPythonApplication rec {
> +  pname = "diceware";
> +  version = "0.9.3";
> +
> +  doCheck = false;

See one of the PR comments above.
