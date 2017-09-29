From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twolame: init at 2017-09-27
Date: Fri, 29 Sep 2017 05:05:20 +0000
Message-ID: <29914.rc141790546@nixpkgs.nixlore.dev>
In-Reply-To: <29914.patch.6024b7abe8ef@nixpkgs.nixlore.dev>
References: <29914@nixpkgs.nixlore.dev> <29914.patch.6024b7abe8ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29914#discussion_r141790546
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/twolame/default.nix b/pkgs/development/libraries/twolame/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    longDescription = ''
> +      TwoLAME is an optimised MPEG Audio Layer 2 (MP2) encoder based on
> +      tooLAME by Mike Cheng, which in turn is based upon the ISO dist10
> +      code and portions of LAME.
> +    '';
> +    homepage = http://www.twolame.org/;
> +    license = with licenses; [ lgpl2Plus ];
> +  };

Please add platforms and maintainers.
