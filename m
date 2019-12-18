From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libspnav: init at 2.3.0
Date: Wed, 18 Dec 2019 13:43:15 +0000
Message-ID: <75866.rc359348783@nixpkgs.nixlore.dev>
In-Reply-To: <75866.patch.725966b870d9@nixpkgs.nixlore.dev>
References: <75866@nixpkgs.nixlore.dev> <75866.patch.725966b870d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75866#discussion_r359348783
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/spacenavd.nix b/nixos/modules/services/hardware/spacenavd.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +let cfg = config.hardware.spacenavd;
> +
> +in {
> +
> +  options = {
> +    hardware.spacenavd = {
> +      enable = mkOption {

use mkEnableOption
