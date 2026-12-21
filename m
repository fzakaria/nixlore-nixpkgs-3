From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuze: init at 0.5.2
Date: Mon, 21 Dec 2026 19:45:08 +0000
Message-ID: <599378.rc5006887915@nixpkgs.nixlore.dev>
In-Reply-To: <599378.patch.895f080db632@nixpkgs.nixlore.dev>
References: <599378@nixpkgs.nixlore.dev> <599378.patch.895f080db632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599378#discussion_r5006887915
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221194508.yBEQi1Ndov41AjU1bNdGwDX6TRbPuU0M7S7SyAe21QE@z>

> diff --git a/pkgs/by-name/nu/nuze/package.nix b/pkgs/by-name/nu/nuze/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +      };
> +    };
> +  };
> +
> +  meta = {
> +    description = "Nu shell for Zenoh";
> +    homepage = "https://github.com/ZettaScaleLabs/nuze";
> +    changelog = "https://github.com/ZettaScaleLabs/nuze/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/ZettaScaleLabs/nuze/releases/tag/${finalAttrs.src.tag}";
```
