From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinchflat-ngx: 2026.11.2 -> 2026.12.0
Date: Wed, 16 Dec 2026 19:49:51 +0000
Message-ID: <603031.rc4952196723@nixpkgs.nixlore.dev>
In-Reply-To: <603031.patch.e346f59ccf41@nixpkgs.nixlore.dev>
References: <603031@nixpkgs.nixlore.dev> <603031.patch.e346f59ccf41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603031#discussion_r4952196723
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216194951.__A4HJ8LqECzLeJLFyAWI5GdUCt_rLzV7z6T5ap_GWc@z>

> diff --git a/pkgs/by-name/pi/pinchflat-ngx/package.nix b/pkgs/by-name/pi/pinchflat-ngx/package.nix
> @@ -1,27 +1,32 @@
>  {
>    apprise,
> -  beamPackages,
> +  beam29Packages,
>    esbuild,
>    fetchFromGitHub,
>    fetchYarnDeps,
> +  ffmpeg,

```suggestion
  ffmpeg-headless,
```
