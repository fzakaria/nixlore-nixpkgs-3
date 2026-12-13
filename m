From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evelens: init at 1.5.5
Date: Sun, 13 Dec 2026 17:38:14 +0000
Message-ID: <601820.rc4905317262@nixpkgs.nixlore.dev>
In-Reply-To: <601820.patch.e039f479833b@nixpkgs.nixlore.dev>
References: <601820@nixpkgs.nixlore.dev> <601820.patch.e039f479833b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601820#discussion_r4905317262
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213173814.ouYdGYpjWOb2p_yoUBtel9AmVDiV6AsGkUfL8SrEjpo@z>

> diff --git a/pkgs/by-name/ev/evelens/package.nix b/pkgs/by-name/ev/evelens/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +
> +        touch $out
> +      '';
> +    };
> +  };
> +
> +  meta = {
> +    description = "Skill planner and character tracker for EVE Online";

```suggestion
    description = "Skill planner and character tracker for EVE Online";
    changelog = "https://github.com/aliacollins/EveLens/releases/tag/${finalAttrs.src.tag}";
```
