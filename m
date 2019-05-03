From: "christianbundy" <christianbundy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] add patchwork
Date: Fri, 03 May 2019 14:33:35 +0000
Message-ID: <59111.rc280799111@nixpkgs.nixlore.dev>
In-Reply-To: <59111.rc280529822@nixpkgs.nixlore.dev>
References: <59111@nixpkgs.nixlore.dev> <59111.rc280529822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59111#discussion_r280799111
X-GitHub-Login: christianbundy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ssb/patchwork/default.nix b/pkgs/applications/networking/ssb/patchwork/default.nix
> @@ -0,0 +1,40 @@
> +{ stdenv, appimage-run, fetchurl, runtimeShell, gsettings-desktop-schemas, gtk3, gobject-introspection, wrapGAppsHook }:
> +
> +let
> +  # latest version that runs without errors
> +  # https://github.com/ssbc/patchwork/issues/972
> +  version = "3.11.4";

Sorry, I read "broken" and thought it was talking about the security vulnerabilities. There's a security issue in 3.11.4 so I'd recommend upgrading ASAP.
