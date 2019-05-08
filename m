From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kcc: init at 5.5.1
Date: Wed, 08 May 2019 15:15:34 +0000
Message-ID: <61146.rc282114467@nixpkgs.nixlore.dev>
In-Reply-To: <61146.patch.8b84ee218bcb@nixpkgs.nixlore.dev>
References: <61146@nixpkgs.nixlore.dev> <61146.patch.8b84ee218bcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61146#discussion_r282114467
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/kcc/default.nix b/pkgs/applications/graphics/kcc/default.nix
> @@ -0,0 +1,20 @@
> +{ lib, python3Packages }:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "KindleComicConverter";

Should not be different from the attribute in `top-level.nix`.
I'm divided on what to use here. On GitHub they use `kcc` but on PyPi they use this...
