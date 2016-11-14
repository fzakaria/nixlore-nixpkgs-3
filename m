From: "dyrnade" <dyrnade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Terminix: init at 1.3.5
Date: Mon, 14 Nov 2016 12:27:23 +0000
Message-ID: <20346.rc87791077@nixpkgs.nixlore.dev>
In-Reply-To: <20346.rc87789838@nixpkgs.nixlore.dev>
References: <20346@nixpkgs.nixlore.dev> <20346.rc87789838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20346#discussion_r87791077
X-GitHub-Login: dyrnade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/terminix/default.nix b/pkgs/applications/misc/terminix/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +, libXext, libsecret, makeWrapper }:
> +
> +stdenv.mkDerivation rec {
> +  name = "terminix-${version}";
> +  version = "1.3.5";
> +
> +  src = fetchurl {
> +    url = "https://github.com/gnunn1/terminix/releases/download/${version}/terminix.zip";

This is prebuilt binary which they provide
https://github.com/gnunn1/terminix/releases/download/1.3.5/terminix.zip

This is source code itself.
https://github.com/gnunn1/terminix/archive/1.3.5.tar.gz

I cant do anything about it.
