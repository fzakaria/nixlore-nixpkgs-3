From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ankiAddons.field-reporter: init
Date: Mon, 21 Dec 2026 10:40:01 +0000
Message-ID: <600636.rc4999958912@nixpkgs.nixlore.dev>
In-Reply-To: <600636.patch.67ee5217dc18@nixpkgs.nixlore.dev>
References: <600636@nixpkgs.nixlore.dev> <600636.patch.67ee5217dc18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600636#discussion_r4999958912
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anki/addons/field-reporter/default.nix b/pkgs/by-name/an/anki/addons/field-reporter/default.nix
> @@ -0,0 +1,32 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  anki-utils,
> +  nix-update-script,
> +}:
> +anki-utils.buildAnkiAddon (finalAttrs: {
> +  pname = "field-reporter";

`pname` and the attribute name should be `fieldreporter`. See https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming
