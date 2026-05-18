From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fastflowlm: init at 1.0.16
Date: Mon, 18 May 2026 21:44:19 +0000
Message-ID: <513841.rc3262379507@nixpkgs.nixlore.dev>
In-Reply-To: <513841.patch.57a0e40ae9d1@nixpkgs.nixlore.dev>
References: <513841@nixpkgs.nixlore.dev> <513841.patch.57a0e40ae9d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513841#discussion_r3262379507
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260518214419.J_JzheYxScRaZhseUA9ccXzeQC22xhtDyEeX9DA-z_c@z>

> diff --git a/pkgs/by-name/to/tokenizers-cpp/package.nix b/pkgs/by-name/to/tokenizers-cpp/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +      platforms = lib.platforms.unix;
> +    };
> +  };
> +in
> +stdenv.mkDerivation {
> +  pname = "tokenizers-cpp";
> +  inherit version src;
> +

```suggestion

  __structuredAttrs = true;
  strictDeps = true;

```
