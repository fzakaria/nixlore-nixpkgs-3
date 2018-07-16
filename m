From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-staging: a release set for the staging branch
Date: Mon, 16 Jul 2018 16:58:50 +0000
Message-ID: <43618.rc202755821@nixpkgs.nixlore.dev>
In-Reply-To: <43618.patch.0a77f5598895@nixpkgs.nixlore.dev>
References: <43618@nixpkgs.nixlore.dev> <43618.patch.0a77f5598895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43618#discussion_r202755821
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-staging.nix b/pkgs/top-level/release-staging.nix
> @@ -0,0 +1,71 @@
> [...]
> +  systemsettings = linux;
> +
> +  # Perl
> +  exiftool = all;
> +
> +  # Python
> +  python27Packages.pytest = all;
> +  python36Packages.pytest = all;

I'd use `python3Packages` to track the current default Python 3.
