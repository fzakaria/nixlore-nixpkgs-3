From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Walabot SDK and module
Date: Mon, 26 Nov 2018 13:59:54 +0000
Message-ID: <46654.rc236264205@nixpkgs.nixlore.dev>
In-Reply-To: <46654.patch.9d3044993963@nixpkgs.nixlore.dev>
References: <46654@nixpkgs.nixlore.dev> <46654.patch.9d3044993963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46654#discussion_r236264205
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/walabot-sdk/default.nix b/pkgs/development/libraries/walabot-sdk/default.nix
> @@ -0,0 +1,35 @@
> +{ stdenv, fetchurl, dpkg }:
> +
> +stdenv.mkDerivation rec {
> +  name = "walabot-sdk-${version}";
> +  version = "1.0.34";
> +
> +  src = fetchurl {
> +    url = "https://s3.eu-central-1.amazonaws.com/walabot/WalabotInstaller/Latest/walabot_maker_${version}_linux_x64.deb";

Can you add as a comment an URL to the place via which you found this URL? I can't find it easily on the website, and it would help when checking for updates.
