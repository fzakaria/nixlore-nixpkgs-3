From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kasane: init at 0.6.0
Date: Tue, 22 Dec 2026 14:19:32 +0000
Message-ID: <504588.rc5018548484@nixpkgs.nixlore.dev>
In-Reply-To: <504588.patch.c929ad77b83c@nixpkgs.nixlore.dev>
References: <504588@nixpkgs.nixlore.dev> <504588.patch.c929ad77b83c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504588#discussion_r5018548484
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kasane/package.nix b/pkgs/by-name/ka/kasane/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +  libxkbcommon,
> +  libx11,
> +  libxcursor,
> +  libxrandr,
> +  libxi,
> +  fontconfig,
> +  freetype,
> +}:

please sort your function inputs. It should follow the following sheme:
```nix
{
# builtins/main functions

# buildinputs

# nativeInputs

# checkInputs

# nativeCheckInputs

# passthru
}:
```
