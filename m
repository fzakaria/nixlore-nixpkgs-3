From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gh-pr-todo: init at 0.4.0
Date: Fri, 24 Apr 2026 14:32:48 +0000
Message-ID: <504436.rc3138378482@nixpkgs.nixlore.dev>
In-Reply-To: <504436.patch.b30065a1b8a3@nixpkgs.nixlore.dev>
References: <504436@nixpkgs.nixlore.dev> <504436.patch.b30065a1b8a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504436#discussion_r3138378482
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260424143248.wEFRpNI5bA9MyBmPBjv-tXxMNd0BxFO6lVBwmvIvwyM@z>

> diff --git a/pkgs/by-name/gh/gh-pr-todo/package.nix b/pkgs/by-name/gh/gh-pr-todo/package.nix
> @@ -0,0 +1,31 @@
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

  __structuredAttrs = true;

```

new ci requirements ....
