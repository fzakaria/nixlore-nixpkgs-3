From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mirakurun: init at 3.3.0
Date: Sun, 09 Aug 2020 09:53:35 +0000
Message-ID: <48740.rc467562288@nixpkgs.nixlore.dev>
In-Reply-To: <48740.rc467168763@nixpkgs.nixlore.dev>
References: <48740@nixpkgs.nixlore.dev> <48740.rc467168763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48740#discussion_r467562288
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/mirakurun.nix b/nixos/modules/services/video/mirakurun.nix
> @@ -0,0 +1,155 @@
> [...]
> +    options = {
> +      services.mirakurun = {
> +        enable = mkEnableOption mirakurun.meta.description;
> +
> +        logLevel = mkOption {
> +          type = types.ints.between (-1) 3;
> +          default = 2;
> +          description = "Mirakurun log level.";

Fixed
