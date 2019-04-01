From: "acyuta108" <acyuta108@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cypress: init at 3.2.0
Date: Mon, 01 Apr 2019 18:47:16 +0000
Message-ID: <58423.rc271002323@nixpkgs.nixlore.dev>
In-Reply-To: <58423.rc270610851@nixpkgs.nixlore.dev>
References: <58423@nixpkgs.nixlore.dev> <58423.rc270610851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58423#discussion_r271002323
X-GitHub-Login: acyuta108
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/cypress/default.nix b/pkgs/development/web/cypress/default.nix
> @@ -0,0 +1,43 @@
> +{stdenv, fetchurl, autoPatchelfHook, xorg, gtk2, gnome2, nss, alsaLib, udev, unzip}:
> +
> +stdenv.mkDerivation rec{
> +  version = "3.2.0";
> +  name = "cypress-${version}";

@ryantm Sure, I'll make the change as requested. I haven't found any documentation on how to maintain multiple versions of a package. In this case, We might need to move forward with 3.1.5 until We resolve the latest issue in 3.2.0 as reported by @macalinao. Can you point me in the right direction? Thanks.
