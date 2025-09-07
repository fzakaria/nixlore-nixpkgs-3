From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gz-tools: set setup-hook for plugins; sdformat: init at 16.1.0
Date: Sun, 07 Sep 2025 02:02:30 +0000
Message-ID: <432526.rc2328440628@nixpkgs.nixlore.dev>
In-Reply-To: <432526.patch.9f0f66dec212@nixpkgs.nixlore.dev>
References: <432526@nixpkgs.nixlore.dev> <432526.patch.9f0f66dec212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432526#discussion_r2328440628
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250907020230.3gWZiRs7aR-c41IuKrdamum9xNP4FcXGQ8-LSSKZ_tM@z>

> diff --git a/pkgs/by-name/sd/sdformat/package.nix b/pkgs/by-name/sd/sdformat/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  cmakeFlags = [
> +    "-DUSE_INTERNAL_URDF=ON"
> +    "-DBUILD_TESTING=ON"
> +  ];
> +
> +  meta = {
> +    description = "Simulation Description Format (SDF) parser and description files";
> +    homepage = "http://sdformat.org/";

Huh, I guess this doesn't support https
