From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ankiAddons.field-reporter: init
Date: Mon, 21 Dec 2026 10:36:52 +0000
Message-ID: <600636.rc4999926625@nixpkgs.nixlore.dev>
In-Reply-To: <600636.r6438631054@nixpkgs.nixlore.dev>
References: <600636@nixpkgs.nixlore.dev> <600636.r6438631054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600636#discussion_r4999926625
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221103652.JsGwRxNEbpyYi5y0YyOry574KCQHxxOKxkCD2zIcofY@z>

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

You could just vendor https://github.com/L-M-Sherlock/FieldReporter/commit/16dac681977fdaff3342c5a1451787a1ff889278 and use the main repo.
