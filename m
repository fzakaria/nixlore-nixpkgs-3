From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kcc: init at 5.5.1
Date: Wed, 08 May 2019 15:55:00 +0000
Message-ID: <61146.rc282132468@nixpkgs.nixlore.dev>
In-Reply-To: <61146.rc282114467@nixpkgs.nixlore.dev>
References: <61146@nixpkgs.nixlore.dev> <61146.rc282114467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61146#discussion_r282132468
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/kcc/default.nix b/pkgs/applications/graphics/kcc/default.nix
> @@ -0,0 +1,20 @@
> +{ lib, python3Packages }:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "KindleComicConverter";

Plus we don't use uppercase in package names (https://nixos.org/nixpkgs/manual/#sec-package-naming)
So it's either `kcc` or `kindlecomicconverter`
