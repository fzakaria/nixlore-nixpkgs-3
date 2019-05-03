From: "thedavidmeister" <thedavidmeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] add patchwork
Date: Fri, 03 May 2019 12:25:12 +0000
Message-ID: <59111.rc280753904@nixpkgs.nixlore.dev>
In-Reply-To: <59111.rc280529038@nixpkgs.nixlore.dev>
References: <59111@nixpkgs.nixlore.dev> <59111.rc280529038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59111#discussion_r280753904
X-GitHub-Login: thedavidmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ssb/patchwork/default.nix b/pkgs/applications/networking/ssb/patchwork/default.nix
> @@ -0,0 +1,40 @@
> +{ stdenv, appimage-run, fetchurl, runtimeShell, gsettings-desktop-schemas, gtk3, gobject-introspection, wrapGAppsHook }:

aight, so there's a WIP tool but nothing stable or "official"

i have zero interest in debating fmt rules outside the context of automated tooling so i'll just do what you're suggesting
