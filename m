From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: 10.9 -> 10.10
Date: Wed, 30 Dec 2026 03:19:25 +0000
Message-ID: <597062.rc5093874707@nixpkgs.nixlore.dev>
In-Reply-To: <597062.rc5092049127@nixpkgs.nixlore.dev>
References: <597062@nixpkgs.nixlore.dev> <597062.rc5092049127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597062#discussion_r5093874707
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sage/sagedoc.nix b/pkgs/by-name/sa/sage/sagedoc.nix
> @@ -28,8 +28,8 @@ stdenv.mkDerivation rec {
>      # Tools needed for meson to run the bootstrap script
>      cp -r "${src}/tools/bootstrap-docs.py" "$SAGE_DOC_SRC_OVERRIDE"
>      cp -r "${src}/build/sage_bootstrap" "$SAGE_DOC_SRC_OVERRIDE"
> +    cp -r "${src}/src/sage_docbuild/generate-references.py" "$SAGE_DOC_SRC_OVERRIDE"
>      chmod -R 755 "$SAGE_DOC_SRC_OVERRIDE/sage_bootstrap/env.py"

Nope
