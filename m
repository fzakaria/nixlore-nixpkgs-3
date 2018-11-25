From: "kliu128" <kliu128@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fusee-launcher: init at unstable-2018-07-14
Date: Sun, 25 Nov 2018 18:08:51 +0000
Message-ID: <50384.rc236083970@nixpkgs.nixlore.dev>
In-Reply-To: <50384.rc236083069@nixpkgs.nixlore.dev>
References: <50384@nixpkgs.nixlore.dev> <50384.rc236083069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50384#discussion_r236083970
X-GitHub-Login: kliu128
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/fusee-launcher/default.nix b/pkgs/development/tools/fusee-launcher/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +, fetchFromGitHub
> +, pkgsCross
> +, makeWrapper
> +} :
> +
> +stdenv.mkDerivation rec {
> +  name = "fusee-launcher-${version}";
> +  version = "unstable-2018-11-14";

Whoops, you're right. Should be fixed now ;)
