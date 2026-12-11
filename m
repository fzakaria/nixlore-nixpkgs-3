From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nezha: 2.12.1 -> 2.12.2; nezha-agent: 2.5.2 -> 2.12.0; nezha-theme-admin: 2.7.1 -> 2.12.0
Date: Fri, 11 Dec 2026 00:05:24 +0000
Message-ID: <598215.rc4881175709@nixpkgs.nixlore.dev>
In-Reply-To: <598215.patch.992dcbfe11e6@nixpkgs.nixlore.dev>
References: <598215@nixpkgs.nixlore.dev> <598215.patch.992dcbfe11e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598215#discussion_r4881175709
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211000524.nU6ZZypKy_7aa7N_45dAGzhY8wn0CyoZrj1qBAfYBBg@z>

> diff --git a/pkgs/by-name/ne/nezha-theme-admin/package.nix b/pkgs/by-name/ne/nezha-theme-admin/package.nix
> @@ -6,21 +6,21 @@
> [...]
>      owner = "nezhahq";
>      repo = "admin-frontend";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-Qd/nRlsDaBK2JgDPjtma+P6Juf4Yr0I1R2Rht0WVi/0=";
> +    hash = "sha256-6McHZVGKkBGH0xjS2tUYq2Cd/gHqnmcc+85Uyo2IpO0=";
>    };
>  
>    # TODO: Remove after upstream fixes resolved missing.

I think this is fixed (resolved is in the [package-lock.json](https://github.com/nezhahq/admin-frontend/blob/v2.9.1/package-lock.json)) -- can you try removing the vendored lockfile?
