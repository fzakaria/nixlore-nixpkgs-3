From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: use wrapQtApp
Date: Thu, 15 Aug 2019 19:27:59 +0000
Message-ID: <66684.rc314462433@nixpkgs.nixlore.dev>
In-Reply-To: <66684.rc314440015@nixpkgs.nixlore.dev>
References: <66684@nixpkgs.nixlore.dev> <66684.rc314440015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66684#discussion_r314462433
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mkvtoolnix/default.nix b/pkgs/applications/video/mkvtoolnix/default.nix
> @@ -4,6 +4,7 @@
>  , withGUI ? true
>    , qtbase ? null
>    , qtmultimedia ? null
> +  , wrapQtAppsHook ? null

I’ve just followed the style of the two lines above.
