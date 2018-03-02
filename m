From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Hangups at 0.4.4
Date: Fri, 02 Mar 2018 00:51:51 +0000
Message-ID: <36189.rc171739832@nixpkgs.nixlore.dev>
In-Reply-To: <36189.patch.726dda6065e2@nixpkgs.nixlore.dev>
References: <36189@nixpkgs.nixlore.dev> <36189.patch.726dda6065e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36189#discussion_r171739832
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/hangups/default.nix b/pkgs/applications/networking/instant-messengers/hangups/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +    sha256 = "1sm8c9mfcdyhlb6k2cq1r4j3zpc4z47z7zs8yycmf45nmv0vg0h9";
> +  };
> + 
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    description = "the first third-party instant messaging client for Google Hangouts";
> +    homepage = http://hangups.readthedocs.io/en/latest/;

In setup.py, this is specified as the homepage: https://github.com/tdryer/hangups
