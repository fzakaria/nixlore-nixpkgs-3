From: "gamb" <gamb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] protonmail-bridge: 1.2.3-1 -> 1.2.6-1
Date: Sat, 02 May 2020 11:24:37 +0000
Message-ID: <84430.rc418946598@nixpkgs.nixlore.dev>
In-Reply-To: <84430.patch.78ad7b1a3fb1@nixpkgs.nixlore.dev>
References: <84430@nixpkgs.nixlore.dev> <84430.patch.78ad7b1a3fb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84430#discussion_r418946598
X-GitHub-Login: gamb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/protonmail-bridge/default.nix b/pkgs/applications/networking/protonmail-bridge/default.nix
> @@ -16,7 +16,7 @@ in mkDerivation {
>  
>    src = fetchurl {
>      url = "https://protonmail.com/download/protonmail-bridge_${version}_amd64.deb";
> -    sha256 = "032ggk9fvd19fbsqkzwzwh0hpyg8gpkrin71di7zsx6ias5innw1";
> +    sha256 = "34fdc917fb2c6f06ec6c6a71041f31ad3599b4ee5556e09ad919c36d71eac247";

Is this correct? I got `0iy2x9qnvhqrv6df0mjmxss9jddd64gh8wbadkn0cvrczcbwkz9l`
