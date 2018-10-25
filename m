From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] tikzit: init at 2.0
Date: Thu, 25 Oct 2018 08:12:42 +0000
Message-ID: <48479.rc228073128@nixpkgs.nixlore.dev>
In-Reply-To: <48479.patch.b6fe3e9988ce@nixpkgs.nixlore.dev>
References: <48479@nixpkgs.nixlore.dev> <48479.patch.b6fe3e9988ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48479#discussion_r228073128
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tikzit/default.nix b/pkgs/tools/typesetting/tikzit/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    longDescription = ''
> +      TikZiT is a simple GUI editor for graphs and string diagrams.
> +      Its native file format is a subset of PGF/TikZ, which means TikZiT files
> +      can be included directly in papers typeset using LaTeX.
> +    '';
> +    homepage = https://tikzit.github.io/;
> +    license = stdenv.lib.licenses.gpl3Plus;
> +    platforms = stdenv.lib.platforms.all;

Same reason: `platforms.all`

By the way, have you been able to test the build on Darwin/macOS ?
