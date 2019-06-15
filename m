From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] initial vdr plugin xineliboutput-2.1.0
Date: Sat, 15 Jun 2019 09:56:00 +0000
Message-ID: <63113.rc294041667@nixpkgs.nixlore.dev>
In-Reply-To: <63113.rc293744921@nixpkgs.nixlore.dev>
References: <63113@nixpkgs.nixlore.dev> <63113.rc293744921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63113#discussion_r294041667
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/vdr/plugins.nix b/pkgs/applications/video/vdr/plugins.nix
> @@ -11,6 +12,8 @@ let
>    };
>  in {
>  
> +  xineliboutput = callPackage ./xineliboutput {};

It is in line with the Nixpkgs trend of breaking down megafiles.
