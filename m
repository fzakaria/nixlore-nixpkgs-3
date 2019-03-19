From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] top-level: Create `pkgs{Build,Host,Target}{Build,Host,Target}`
Date: Tue, 19 Mar 2019 22:34:12 +0000
Message-ID: <57611.rc267124566@nixpkgs.nixlore.dev>
In-Reply-To: <57611.patch.70d71bbbe46e@nixpkgs.nixlore.dev>
References: <57611@nixpkgs.nixlore.dev> <57611.patch.70d71bbbe46e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57611#discussion_r267124566
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -21,18 +21,23 @@
> [...]
> +  #     pkgsBuildHost = ...;
> +  #     pkgsBuildTarget = ...;
> +  #     pkgsHostHost = ...;
> +  #     # pkgsHostTarget skipped on purpose.
> +  #     pkgsTargetTarget ...;
> +  #   }
> +  #
> +  # These are references to adjacent bootstrapping stages. The more familiar

Maybe put this in Nixpkgs documentation.
