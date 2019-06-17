From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] initial vdr plugin xineliboutput-2.1.0
Date: Mon, 17 Jun 2019 16:51:16 +0000
Message-ID: <63113.rc294392499@nixpkgs.nixlore.dev>
In-Reply-To: <63113.rc293908223@nixpkgs.nixlore.dev>
References: <63113@nixpkgs.nixlore.dev> <63113.rc293908223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63113#discussion_r294392499
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/vdr/xineliboutput/default.nix b/pkgs/applications/video/vdr/xineliboutput/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    passthru.requiredXinePlugins = [ xineLib self ];
> +
> +    meta = with lib;{
> +      homepage = https://sourceforge.net/projects/xineliboutput/;
> +      description = "xine-lib based software output device for VDR.";
> +      maintainers = [ maintainers.ck3d ];
> +      license = licenses.gpl2;
> +      platforms = [ "i686-linux" "x86_64-linux" ];

It could be, but I could not test it. I use now the same platform settings a the main application.
