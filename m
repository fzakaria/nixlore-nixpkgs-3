From: "proItheus" <proItheus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ankiAddons.field-reporter: init
Date: Tue, 22 Dec 2026 10:29:05 +0000
Message-ID: <600636.rc5015520725@nixpkgs.nixlore.dev>
In-Reply-To: <600636.rc4999926625@nixpkgs.nixlore.dev>
References: <600636@nixpkgs.nixlore.dev> <600636.rc4999926625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600636#discussion_r5015520725
X-GitHub-Login: proItheus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anki/addons/field-reporter/default.nix b/pkgs/by-name/an/anki/addons/field-reporter/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  anki-utils,
> +  nix-update-script,
> +}:
> +anki-utils.buildAnkiAddon (finalAttrs: {
> +  pname = "field-reporter";
> +  version = "0-unstable-2026-01-12";
> +  src = fetchFromGitHub {
> +    owner = "L-M-Sherlock";

done
