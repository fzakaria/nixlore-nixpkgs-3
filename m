From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] essentia: init at 2.1_beta5
Date: Sat, 05 Oct 2019 07:19:11 +0000
Message-ID: <70389.rc331736654@nixpkgs.nixlore.dev>
In-Reply-To: <70389.rc331706666@nixpkgs.nixlore.dev>
References: <70389@nixpkgs.nixlore.dev> <70389.rc331706666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70389#discussion_r331736654
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/essentia/default.nix b/pkgs/development/libraries/essentia/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +    ++ lib.optionals (gaiaSupport) [ "--with-gaia" ]
> +    ++ lib.optionals (withVamp) [ "--with-vamp" ]
> +    ++ lib.optionals (withExamples) [ "--with-examples" ]
> +  ;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/MTG/essentia";
> +    description = "C++ library with python bindings which implements similarity measures and classiﬁcations on the results of audio analysis, and generates classiﬁcation models that Essentia can use to compute high-level description of music";

:+1:.
