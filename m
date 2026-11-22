From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tracy: 0.13.1 -> {0.14.1, 0.15.1}
Date: Sun, 22 Nov 2026 14:07:34 +0000
Message-ID: <590887.rc4658429939@nixpkgs.nixlore.dev>
In-Reply-To: <590887.patch.2af51c01bac8@nixpkgs.nixlore.dev>
References: <590887@nixpkgs.nixlore.dev> <590887.patch.2af51c01bac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590887#discussion_r4658429939
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261122140734.TqHh5SXtjgtlfbPszi7Nx0bOqH1UDO-CNRDefeit6eQ@z>

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1825,6 +1825,8 @@ with pkgs;
>      tracy_0_11
>      tracy_0_12
>      tracy_0_13
> +    tracy_0_14
> +    tracy_0_15

Why do we need 5 versions of this program?
