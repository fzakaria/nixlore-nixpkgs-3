From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/auditd: init at 2.7.6
Date: Sun, 09 Jul 2017 16:16:28 +0000
Message-ID: <27261.rc126309000@nixpkgs.nixlore.dev>
In-Reply-To: <27261.rc126308396@nixpkgs.nixlore.dev>
References: <27261@nixpkgs.nixlore.dev> <27261.rc126308396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27261#discussion_r126309000
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/auditd.nix b/nixos/modules/security/auditd.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +let
> +  cfg = config.security.auditd;
> +in {
> +  options = {
> +    security.auditd = {
> +      enable = mkOption {
> +        type        = types.enum [ false true ];

ah sorry :) copy pasta
