From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zrythm: init at 0.8.252
Date: Fri, 12 Jun 2020 11:07:16 +0000
Message-ID: <85553.rc439355535@nixpkgs.nixlore.dev>
In-Reply-To: <85553.patch.a2789a253697@nixpkgs.nixlore.dev>
References: <85553@nixpkgs.nixlore.dev> <85553.patch.a2789a253697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85553#discussion_r439355535
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/zrythm/default.nix b/pkgs/applications/audio/zrythm/default.nix
> @@ -0,0 +1,124 @@
> [...]
> +    help2man
> +    libxml2
> +    meson
> +    ninja
> +    pandoc
> +    pkg-config
> +    python3
> +    python3Packages.sphinx

```suggestion
    python3.pkgs.sphinx
```
