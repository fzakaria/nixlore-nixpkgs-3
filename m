From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simple-viewer-gl: init at 3.1.7
Date: Sun, 29 Nov 2020 00:39:09 +0000
Message-ID: <82273.rc532124166@nixpkgs.nixlore.dev>
In-Reply-To: <82273.patch.81972fc701a4@nixpkgs.nixlore.dev>
References: <82273@nixpkgs.nixlore.dev> <82273.patch.81972fc701a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82273#discussion_r532124166
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/simple-viewer-gl/default.nix b/pkgs/applications/graphics/simple-viewer-gl/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    description = "Tiny image viewer based on OpenGL";
> +    homepage = "https://www.ugolnik.info/simple-viewer-gl";
> +    license = licenses.gpl2;
> +    platforms = platforms.linux ++ platforms.darwin;
> +    maintainers = with maintainers; [ caadar ];
> +  };
> +
> +}

```suggestion
  };
}
```
