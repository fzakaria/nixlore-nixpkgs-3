From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] droid-juicer: init at 0.4.3
Date: Sat, 02 Jan 2027 02:22:14 +0000
Message-ID: <603632.rc5120174084@nixpkgs.nixlore.dev>
In-Reply-To: <603632.patch.2137e3172618@nixpkgs.nixlore.dev>
References: <603632@nixpkgs.nixlore.dev> <603632.patch.2137e3172618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603632#discussion_r5120174084
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/droid-juicer/package.nix b/pkgs/by-name/dr/droid-juicer/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +    })
> +    # https://gitlab.com/mobian1/droid-juicer/-/merge_requests/48
> +    (fetchpatch2 {
> +      name = "allow-specifying-paths-from-env.patch";
> +      url = "https://gitlab.com/phodina/droid-juicer/-/commit/08e29ed3f0700897c044007a112b0a698dc70aa8.patch";
> +      hash = "sha256-Y2E+2yPqsWSoHSQ2DV5mWPYex1J0Ocp+W+kK2aF6tKo=";
> +    })
> +    (fetchpatch2 {

This one is lacking a reference to an upstream PR to the droid-juicer project, demonstrating that it's actually ever going to be merged.
