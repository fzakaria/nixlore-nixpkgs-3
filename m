From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nginx-sso: init at 0.15.1 (+ nixos service/test)
Date: Tue, 29 Jan 2019 18:54:48 +0000
Message-ID: <53002.rc251969319@nixpkgs.nixlore.dev>
In-Reply-To: <53002.rc251967746@nixpkgs.nixlore.dev>
References: <53002@nixpkgs.nixlore.dev> <53002.rc251967746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53002#discussion_r251969319
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/nginx-sso.nix b/nixos/modules/services/security/nginx-sso.nix
> @@ -0,0 +1,56 @@
> [...]
> +in {
> +  options.services.nginx.sso = {
> +    enable = mkEnableOption "nginx-sso service";
> +
> +    configuration = mkOption {
> +      type = types.attrsOf types.unspecified;
> +      default = {};
> +      example = {

Done.
