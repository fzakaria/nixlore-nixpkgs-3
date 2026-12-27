From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] djv: 3.1.1 -> 3.8.0, dependencies update, add VuiMuich to maintainers
Date: Sun, 27 Dec 2026 16:37:55 +0000
Message-ID: <604187.rc5067342088@nixpkgs.nixlore.dev>
In-Reply-To: <604187.patch.2d3d4f21d59c@nixpkgs.nixlore.dev>
References: <604187@nixpkgs.nixlore.dev> <604187.patch.2d3d4f21d59c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604187#discussion_r5067342088
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227163755.me5gdS3fQ-ITgh3s_7Dp9WXHTsu4wEOQld7t0AoAA7Q@z>

> diff --git a/pkgs/by-name/tl/tlrender/package.nix b/pkgs/by-name/tl/tlrender/package.nix
> @@ -49,44 +46,28 @@
>    enableShared ? !stdenv.hostPlatform.isStatic,
>    enableProgram ? true,
>    enableExamples ? false,
> +  subprocess-h,
> +  openimageio,

Same, move next to the other `buildInputs`.
