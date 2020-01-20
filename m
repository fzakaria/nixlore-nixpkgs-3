From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update wine{unstable,staging,gecko,mono,winetricks}
Date: Mon, 20 Jan 2020 20:13:04 +0000
Message-ID: <78081.rc368711340@nixpkgs.nixlore.dev>
In-Reply-To: <78081.rc368489881@nixpkgs.nixlore.dev>
References: <78081@nixpkgs.nixlore.dev> <78081.rc368489881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78081#discussion_r368711340
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/airwave/default.nix b/pkgs/applications/audio/airwave/default.nix
> @@ -14,11 +14,10 @@ let
>    };
>  
>    vst-sdk = stdenv.mkDerivation rec {
> -    name = "vstsdk368_08_11_2017_build_121";
> -    src = requireFile {
> -      name = "${name}.zip";
> -      url = "http://www.steinberg.net/en/company/developers.html";
> -      sha256 = "e0f235d8826d70f1ae0ae5929cd198acae1ecff74612fde5c60cbfb45c2f4a70";

Yeah, I will, I accidentally bundled it :)
