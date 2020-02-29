From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: Must-Staple and extra flags
Date: Sat, 29 Feb 2020 16:47:16 +0000
Message-ID: <80900.rc386040059@nixpkgs.nixlore.dev>
In-Reply-To: <80900.rc386034103@nixpkgs.nixlore.dev>
References: <80900@nixpkgs.nixlore.dev> <80900.rc386034103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80900#discussion_r386040059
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

@emilazy please see https://github.com/NixOS/rfcs/pull/64 for discussion. I would encourage you to participate in the RFC process to share your input!
