From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xbstrap: init at 0.36
Date: Sun, 16 Aug 2026 17:20:19 +0000
Message-ID: <551905.rc3792326367@nixpkgs.nixlore.dev>
In-Reply-To: <551905.patch.6d268064887f@nixpkgs.nixlore.dev>
References: <551905@nixpkgs.nixlore.dev> <551905.patch.6d268064887f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551905#discussion_r3792326367
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260816172019.-eyqT6RieD9Ex2wv9SYFJx_WlPr91I1Vv8RS03-haEc@z>

> diff --git a/pkgs/by-name/y4/y4/package.nix b/pkgs/by-name/y4/y4/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    pyyaml
> +  ];
> +
> +  __structuredAttrs = true;
> +
> +  meta = {
> +    changelog = "https://github.com/managarm/y4/releases/tag/v${finalAttrs.version}";
> +    description = "A purely functional DSL to process YAML";

```suggestion
    description = "Purely functional DSL to process YAML";
```
