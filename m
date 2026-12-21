From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuze: init at 0.5.2
Date: Mon, 21 Dec 2026 21:30:30 +0000
Message-ID: <599378.rc5008221664@nixpkgs.nixlore.dev>
In-Reply-To: <599378.rc5006887915@nixpkgs.nixlore.dev>
References: <599378@nixpkgs.nixlore.dev> <599378.rc5006887915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599378#discussion_r5008221664
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

done
