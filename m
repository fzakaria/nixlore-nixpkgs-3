From: "phile314" <phile314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hail: Add NixOS module
Date: Tue, 22 Aug 2017 06:56:23 +0000
Message-ID: <28442.rc134397876@nixpkgs.nixlore.dev>
In-Reply-To: <28442.rc134330449@nixpkgs.nixlore.dev>
References: <28442@nixpkgs.nixlore.dev> <28442.rc134330449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28442#discussion_r134397876
X-GitHub-Login: phile314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/hail.nix b/nixos/modules/services/continuous-integration/hail.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  ###### interface
> +
> +  options.services.hail = {
> +    enable = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = "Enable Hail Auto Update Service.";

Done.
