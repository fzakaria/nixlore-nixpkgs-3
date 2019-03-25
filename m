From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brillo: init at 1.4.8
Date: Mon, 25 Mar 2019 18:53:43 +0000
Message-ID: <58173.rc268801428@nixpkgs.nixlore.dev>
In-Reply-To: <58173.rc268758347@nixpkgs.nixlore.dev>
References: <58173@nixpkgs.nixlore.dev> <58173.rc268758347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58173#discussion_r268801428
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/brillo/default.nix b/pkgs/os-specific/linux/brillo/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +let
> +  v = "1.4.3";
> +in
> +stdenv.mkDerivation {
> +  version = v;
> +  name = "brillo-${v}";
> +  src = fetchurl {

Didn't know about this function, will change now
