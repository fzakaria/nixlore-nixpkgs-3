From: "dmfrpro" <dmfrpro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] optee: 4.7.0 -> 4.11.0, add new platforms
Date: Mon, 14 Dec 2026 22:32:04 +0000
Message-ID: <602133.rc4921256437@nixpkgs.nixlore.dev>
In-Reply-To: <602133.rc4918129856@nixpkgs.nixlore.dev>
References: <602133@nixpkgs.nixlore.dev> <602133.rc4918129856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602133#discussion_r4921256437
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214223204.wmV-GAYQxWjoEETeLdHA3jV90hoxHHSk-y3SBQRtTRc@z>

> diff --git a/pkgs/misc/optee-os/default.nix b/pkgs/misc/optee-os/default.nix
> @@ -24,18 +26,46 @@ let
>        platform,
>        extraMakeFlags ? [ ],
>        extraMeta ? { },
> +      extraNativeBuildInputs ? [ ],

fixed
