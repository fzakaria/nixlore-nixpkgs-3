From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/t3code: init
Date: Sat, 24 Oct 2026 19:14:08 +0000
Message-ID: <566470.rc4368193019@nixpkgs.nixlore.dev>
In-Reply-To: <566470.patch.75d2c513797d@nixpkgs.nixlore.dev>
References: <566470@nixpkgs.nixlore.dev> <566470.patch.75d2c513797d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566470#discussion_r4368193019
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261024191408.7ZG-IS2rBrWLMU5EiNIwZmVocQr02vtu3bm85cOnAaE@z>

> diff --git a/nixos/modules/services/web-apps/t3code.nix b/nixos/modules/services/web-apps/t3code.nix
> @@ -0,0 +1,86 @@
> [...]
> +
> +    package = lib.mkPackageOption pkgs "t3code-cli" {
> +      example = "t3code-cli.override { enableClaude = true; }";
> +    };
> +
> +    user = lib.mkOption {
> +      type = lib.types.str;
> +      example = "alice";

Provide default value
