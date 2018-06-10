From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] color_coded: init at 2017-10-30
Date: Sun, 10 Jun 2018 21:20:48 +0000
Message-ID: <33060.rc194270841@nixpkgs.nixlore.dev>
In-Reply-To: <33060.rc159304336@nixpkgs.nixlore.dev>
References: <33060@nixpkgs.nixlore.dev> <33060.rc159304336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33060#discussion_r194270841
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/default.nix b/pkgs/misc/vim-plugins/default.nix
> @@ -941,6 +942,35 @@ rec {
> [...]
> +    src = fetchgit {
> +      url = "https://github.com/jeaye/color_coded";
> +      rev = "b450a19bdaaced760ad4c78558043d77bf3ed902";
> +      sha256 = "1sq68c2hx4q95ibdxkywbdksc6lcmmb206acy0704957m8sc8n1f";
> +    };
> +    dependencies = [];
> +    buildInputs = [
> +      stdenv

Did this ever happen?
