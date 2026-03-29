From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gh-pr-todo: init at 0.4.0
Date: Sun, 29 Mar 2026 20:31:36 +0000
Message-ID: <504436.rc3006734255@nixpkgs.nixlore.dev>
In-Reply-To: <504436.patch.b30065a1b8a3@nixpkgs.nixlore.dev>
References: <504436@nixpkgs.nixlore.dev> <504436.patch.b30065a1b8a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504436#discussion_r3006734255
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260329203136.RHqmO7LhzrgcyNJ_aDOYtJbZy_soLbO8gi_LaqJxz14@z>

> diff --git a/pkgs/by-name/gh/gh-pr-todo/package.nix b/pkgs/by-name/gh/gh-pr-todo/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    owner = "Suree33";
> +    repo = "gh-pr-todo";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-F1gPI2Qoebm3GdtsV4JyZqBQyJtjgNWV1IjA5RzK04s=";
> +  };
> +
> +  vendorHash = "sha256-a+WKEWXC917SAOuOM6bGZuGHkvbwehNbo1tjhsjoAhE=";
> +

```suggestion

  passthru.updateScript = nix-update-script { };

```
