From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: Must-Staple and extra flags
Date: Sat, 29 Feb 2020 15:09:15 +0000
Message-ID: <80900.rc386034103@nixpkgs.nixlore.dev>
In-Reply-To: <80900.patch.ffb7b984b2c5@nixpkgs.nixlore.dev>
References: <80900@nixpkgs.nixlore.dev> <80900.patch.ffb7b984b2c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80900#discussion_r386034103
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -136,6 +136,25 @@ let
> [...]
> +
> +      ocspMustStaple = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = ''
> +          Turns on the OCSP Must-Staple TLS extension.
> +          Make sure you know what you're doing! See:
> +          https://blog.apnic.net/2019/01/15/is-the-web-ready-for-ocsp-must-staple/

Real nitpick here... but wrapping in a `link` tag or whatever is always nice for easy clicking!
