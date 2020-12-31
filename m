From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] resholve: init at 0.4.0
Date: Thu, 31 Dec 2020 06:49:48 +0000
Message-ID: <85827.rc550411415@nixpkgs.nixlore.dev>
In-Reply-To: <85827.rc550364329@nixpkgs.nixlore.dev>
References: <85827@nixpkgs.nixlore.dev> <85827.rc550364329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85827#discussion_r550411415
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/deps.nix b/pkgs/development/misc/resholve/deps.nix
> @@ -0,0 +1,150 @@
> [...]
> +    # };
> +
> +    # src = stdenv.lib.sourceByRegex (fetchFromGitHub {
> +    #   owner = "oilshell";
> +    #   repo = "oil";
> +    #   rev = "ea80cdad7ae1152a25bd2a30b87fe3c2ad32394a";
> +    #   sha256 = "0pxn0f8qbdman4gppx93zwml7s5byqfw560n079v68qjgzh2brq2";
> +    # }) [".*"];

I pared comments back in 240bf06--is that what you had in mind?
