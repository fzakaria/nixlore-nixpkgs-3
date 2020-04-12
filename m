From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtkit: 0.11 -> 0.13
Date: Sun, 12 Apr 2020 01:31:50 +0000
Message-ID: <85030.rc407131523@nixpkgs.nixlore.dev>
In-Reply-To: <85030.patch.f9ac4948919b@nixpkgs.nixlore.dev>
References: <85030@nixpkgs.nixlore.dev> <85030.patch.f9ac4948919b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85030#discussion_r407131523
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rtkit/default.nix b/pkgs/os-specific/linux/rtkit/default.nix
> @@ -1,43 +1,46 @@
> [...]
> -      sha256 = "0hp1blbi359qz8fmr6nj4w9yc0jf3dd176f8pn25wdj38n13qkix";
> -    })
> -
> -    # Fix format string errors due to -Werror=format-security
> -    (fetchpatch {
> -      url = "https://sources.debian.org/data/main/r/rtkit/0.11-6/debian/patches/0006-fix-format-strings.patch";
> -      sha256 = "09mr89lh16jvz6cqw00zmh0xk919bjfhjkvna1czwmafwy9p7kgp";
> +      url = "https://patch-diff.githubusercontent.com/raw/heftig/rtkit/pull/18.patch";

Same for this one
