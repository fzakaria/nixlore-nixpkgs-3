From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onedrive: 2.3.10 -> 2.3.11
Date: Wed, 13 Nov 2019 19:35:43 +0000
Message-ID: <73360.rc345960634@nixpkgs.nixlore.dev>
In-Reply-To: <73360.rc345955833@nixpkgs.nixlore.dev>
References: <73360@nixpkgs.nixlore.dev> <73360.rc345955833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73360#discussion_r345960634
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/onedrive/default.nix b/pkgs/applications/networking/sync/onedrive/default.nix
> @@ -7,14 +7,14 @@
>  }:
>  
>  stdenv.mkDerivation rec {
> -  pname = "onedrive";
> -  version = "2.3.10";
> +  pname = "onedrive-abraunegg";

I too tend to agree with this opinion. Nothing makes `@skilion`'s version superior besides the fact it was there from before. OTH, what makes `@abraunegg`'s version superior IMO is the fact it is actually maintained - `@skilion`'s version was last updated in 2018.

@SRGOM Is this crucial for repology's updaters to pick it up from Nixpkgs? Even if the answer is yes, I don't think it would matter that much because I don't think other repos update this package that often - meaning @ryantm's bot wouldn't try to update it.

BTW if you are interested in making packages updates more autonomic and with better connection to upstream, you may be interested in: https://github.com/repology/repology-updater/issues/938
