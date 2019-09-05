From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagecodecs-lite: init at 2019.4.20
Date: Thu, 05 Sep 2019 10:40:19 +0000
Message-ID: <62754.rc321189551@nixpkgs.nixlore.dev>
In-Reply-To: <62754.patch.d0a442f6e55a@nixpkgs.nixlore.dev>
References: <62754@nixpkgs.nixlore.dev> <62754.patch.d0a442f6e55a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62754#discussion_r321189551
X-GitHub-Login: aanderse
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

Quote please.
