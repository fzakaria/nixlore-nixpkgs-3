From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: init at 0.24.0
Date: Sat, 06 Oct 2018 06:45:40 +0000
Message-ID: <47864.rc223173731@nixpkgs.nixlore.dev>
In-Reply-To: <47864.patch.c90ad779a00b@nixpkgs.nixlore.dev>
References: <47864@nixpkgs.nixlore.dev> <47864.patch.c90ad779a00b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47864#discussion_r223173731
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/brave/default.nix b/pkgs/applications/networking/browsers/brave/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +
> +
> +in stdenv.mkDerivation rec {
> +    name = "brave";
> +    version = "0.24.0";
> +
> +    src = fetchurl {
> +        url = "https://github.com/brave/browser-laptop/releases/download/v${version}dev/brave_${version}_amd64.deb";

The github page redirects me to this site: https://github.com/brave/brave-browser
