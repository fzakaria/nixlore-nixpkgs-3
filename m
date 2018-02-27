From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diceware: init at 0.9.3
Date: Tue, 27 Feb 2018 00:36:53 +0000
Message-ID: <35569.rc170782868@nixpkgs.nixlore.dev>
In-Reply-To: <35569.patch.55b224393643@nixpkgs.nixlore.dev>
References: <35569@nixpkgs.nixlore.dev> <35569.patch.55b224393643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35569#discussion_r170782868
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/diceware/default.nix b/pkgs/tools/security/diceware/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  version = "0.9.3";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0p09q6945qvdmvckjl8rfqx0g8nf6igc3c6rab6v74k9bsmbf15p";
> +  };
> +
> +  preCheck = ''

`prePatch`
