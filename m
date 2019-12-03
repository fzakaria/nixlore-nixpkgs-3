From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] firefox: 70.0.1 -> 71.0
Date: Tue, 03 Dec 2019 13:53:34 +0000
Message-ID: <74905.rc353190029@nixpkgs.nixlore.dev>
In-Reply-To: <74905.rc353172051@nixpkgs.nixlore.dev>
References: <74905@nixpkgs.nixlore.dev> <74905.rc353172051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74905#discussion_r353190029
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -95,7 +95,7 @@ let
>    browserPatches = [
>      ./env_var_for_system_dir.patch
>    ]
> -  ++ lib.optional (lib.versionAtLeast ffversion "63" && lib.versionOlder ffversion "69")
> +  ++ lib.optional (lib.versionAtLeast ffversion "63" && lib.versionOlder ffversion "68.2.0")

Fixed.
