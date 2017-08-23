From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] airsonic: init at 10.0.0
Date: Wed, 23 Aug 2017 12:30:50 +0000
Message-ID: <28476.rc134737406@nixpkgs.nixlore.dev>
In-Reply-To: <28476.rc134567057@nixpkgs.nixlore.dev>
References: <28476@nixpkgs.nixlore.dev> <28476.rc134567057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28476#discussion_r134737406
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/airsonic.nix b/nixos/modules/services/misc/airsonic.nix
> @@ -0,0 +1,119 @@
> [...]
> +
> +let
> +  cfg = config.services.airsonic;
> +in {
> +  options = {
> +
> +    services.airsonic = {
> +      enable = mkEnableOption "Airsonic";

fixed.
