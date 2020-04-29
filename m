From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: wrapper: add libva to libs
Date: Wed, 29 Apr 2020 00:07:58 +0000
Message-ID: <81917.rc416997425@nixpkgs.nixlore.dev>
In-Reply-To: <81917.rc415770158@nixpkgs.nixlore.dev>
References: <81917@nixpkgs.nixlore.dev> <81917.rc415770158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81917#discussion_r416997425
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -23,6 +23,7 @@
>  , gtk3Support ? true, gtk2, gtk3, wrapGAppsHook
>  , waylandSupport ? true, libxkbcommon
>  , gssSupport ? true, kerberos
> +, vaapiSupport ? true, libva

Sorry about the confusion here. I'd never meant to push the source build changes publicly and was hoping I could just get it working. I've decided instead to just keep the changes to the wrapper for this PR. Going to resolve this accordingly.
