From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-jsonstruct: init at 3.4.0
Date: Thu, 12 Feb 2026 13:39:47 +0000
Message-ID: <478498.rc2798962140@nixpkgs.nixlore.dev>
In-Reply-To: <478498.patch.b176a1c02e62@nixpkgs.nixlore.dev>
References: <478498@nixpkgs.nixlore.dev> <478498.patch.b176a1c02e62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478498#discussion_r2798962140
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260212133947.wgZNlHsLBPK-ddOLhDbpBnZGIbIavq2sILs24bD_Vic@z>

> diff --git a/pkgs/by-name/go/go-jsonstruct/package.nix b/pkgs/by-name/go/go-jsonstruct/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "Go struct generator from JSON or YAML";
> +    homepage = "https://github.com/twpayne/go-jsonstruct";
> +    changelog = "https://github.com/twpayne/go-jsonstruct/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.bsd2;
> +    maintainers = with lib.maintainers; [ poptart ];

```suggestion
    maintainers = with lib.maintainers; [ poptart ];
    mainProgram = "gojsonstruct"
```
