From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zrythm: init at 0.8.252
Date: Fri, 12 Jun 2020 08:39:27 +0000
Message-ID: <85553.rc439287104@nixpkgs.nixlore.dev>
In-Reply-To: <85553.patch.a2789a253697@nixpkgs.nixlore.dev>
References: <85553@nixpkgs.nixlore.dev> <85553.patch.a2789a253697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85553#discussion_r439287104
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/zrythm/default.nix b/pkgs/applications/audio/zrythm/default.nix
> @@ -0,0 +1,125 @@
> [...]
> +    help2man
> +    python3
> +    libxml2
> +  ];
> +
> +  buildInputs = [
> +    guile
> +    gtksourceview

```suggestion
    gtksourceview3
```
