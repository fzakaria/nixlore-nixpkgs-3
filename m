From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lilypond: add openlilylib-fonts and lilypond-with-fonts
Date: Mon, 06 Mar 2017 09:57:43 +0000
Message-ID: <23548.rc104377841@nixpkgs.nixlore.dev>
In-Reply-To: <23548.rc104361358@nixpkgs.nixlore.dev>
References: <23548@nixpkgs.nixlore.dev> <23548.rc104361358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23548#discussion_r104377841
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/lilypond/fonts.nix b/pkgs/misc/lilypond/fonts.nix
> @@ -0,0 +1,122 @@
> [...]
> +        maintainers = (a.meta.maintainers or []) ++ [ maintainers.yurrriq ];
> +      };
> +    });
> +
> +in
> +
> +{
> +  beethoven = olpFont {

Probably ok for the moment.
