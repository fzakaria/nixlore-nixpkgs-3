From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ankiAddons.field-reporter: init
Date: Tue, 22 Dec 2026 19:48:39 +0000
Message-ID: <600636.rc5023012011@nixpkgs.nixlore.dev>
In-Reply-To: <600636.patch.9e31a6ca93d9@nixpkgs.nixlore.dev>
References: <600636@nixpkgs.nixlore.dev> <600636.patch.9e31a6ca93d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600636#discussion_r5023012011
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anki/addons/fieldreporter/default.nix b/pkgs/by-name/an/anki/addons/fieldreporter/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  fetchFromGitHub,
> +  fetchpatch2,
> +  anki-utils,
> +  nix-update-script,
> +}:
> +anki-utils.buildAnkiAddon (finalAttrs: {
> +  pname = "fieldreporter";
> +  version = "0-unstable-2026-01-12";

`0-unstable-2022-07-23` for the commit used now.
