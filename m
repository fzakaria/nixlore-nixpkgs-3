From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mcp-atlassian: init at 0.25.2
Date: Wed, 07 Oct 2026 02:02:15 +0000
Message-ID: <567590.rc4202304397@nixpkgs.nixlore.dev>
In-Reply-To: <567590.patch.d9f3b52f1fab@nixpkgs.nixlore.dev>
References: <567590@nixpkgs.nixlore.dev> <567590.patch.d9f3b52f1fab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567590#discussion_r4202304397
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261007020215.9tq9uk-U2RcJmZnJJWhvIUoj99oRiM5aBcARokTJK94@z>

> diff --git a/pkgs/development/python-modules/markdown-to-confluence/default.nix b/pkgs/development/python-modules/markdown-to-confluence/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    requests
> +    truststore
> +  ];
> +
> +  pythonRelaxDeps = [
> +    "cattrs"
> +    "orjson"
> +    "pymdown-extensions"

We could update those packages.
