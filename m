From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add Source Han Serif font
Date: Tue, 04 Apr 2017 15:26:34 +0000
Message-ID: <24624.rc109695288@nixpkgs.nixlore.dev>
In-Reply-To: <24624.patch.2994f14edbf0@nixpkgs.nixlore.dev>
References: <24624@nixpkgs.nixlore.dev> <24624.patch.2994f14edbf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24624#discussion_r109695288
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/source-han-serif/default.nix b/pkgs/data/fonts/source-han-serif/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +      cp $( find . -name '*.otf' ) $out/share/fonts/opentype
> +    '';
> +
> +    meta = {
> +      description = "${language} subset of an open source Pan-CJK serif typeface";
> +      homepage = https://github.com/adobe-fonts/source-han-sans;
> +      license = stdenv.lib.licenses.ofl;
> +      platforms = stdenv.lib.platforms.unix;

Do you want to maintain this package?
