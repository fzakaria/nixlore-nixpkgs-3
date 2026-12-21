From: "Ruixi-rebirth" <Ruixi-rebirth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] binance: init at 2.6.1
Date: Mon, 21 Dec 2026 15:48:13 +0000
Message-ID: <604289.rc5003850399@nixpkgs.nixlore.dev>
In-Reply-To: <604289.rc5001119002@nixpkgs.nixlore.dev>
References: <604289@nixpkgs.nixlore.dev> <604289.rc5001119002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604289#discussion_r5003850399
X-GitHub-Login: Ruixi-rebirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221154813.Yl-nMKexMGUi4oAIlVVC8u7AELCqVTeMWEEhObXz-dg@z>

> diff --git a/pkgs/by-name/bi/binance/package.nix b/pkgs/by-name/bi/binance/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "binance";
> +  version = "2.6.1";
> +
> +  src = fetchurl {
> +    url = "https://download.binance.com/desktop/linux/production/binance-${finalAttrs.version}-amd64-linux.deb";
> +    hash = "sha512-plYOMx1lt+/esU8bRVmNVNmtJCoZalaPCPkoDUlrGV7TzeRfZ2xeVzSem0HJYfGsLSZCZ7OY/w4EGbAE1IFmPA==";

Done
