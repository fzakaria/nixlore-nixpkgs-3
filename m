From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Tifffile
Date: Thu, 06 Jun 2019 06:39:10 +0000
Message-ID: <62755.rc291038061@nixpkgs.nixlore.dev>
In-Reply-To: <62755.r246383987@nixpkgs.nixlore.dev>
References: <62755@nixpkgs.nixlore.dev> <62755.r246383987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62755#discussion_r291038061
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imagecodecs-lite/default.nix b/pkgs/development/python-modules/imagecodecs-lite/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  };
> +
> +  checkInputs = [ pytest ];
> +  propagatedBuildInputs = [ numpy cython ];
> +
> +  meta = with lib; {
> +    description = "Block-oriented, in-memory buffer transformation, compression, and decompression functions.";
> +    homepage = https://www.lfd.uci.edu/~gohlke/;

The unquoted URL syntax is going to be deprecated, as discussed in RFC 0045.
