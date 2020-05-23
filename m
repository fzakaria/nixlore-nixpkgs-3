From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helm3: init at 3.0.0 (help wanted)
Date: Sat, 23 May 2020 08:49:24 +0000
Message-ID: <73916.rc429528262@nixpkgs.nixlore.dev>
In-Reply-To: <73916.patch.4cb8d7e40e7e@nixpkgs.nixlore.dev>
References: <73916@nixpkgs.nixlore.dev> <73916.patch.4cb8d7e40e7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73916#discussion_r429528262
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm3/default.nix b/pkgs/applications/networking/cluster/helm3/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    repo = "helm";
> +    rev = "v${version}";
> +    sha256 = "0gx5gmj1470q3gj8v043dmm31skf83p1ckzdcfzx8wdjlglsljrj";
> +  };
> +
> +  modSha256 = "06599w4rvipb669vc5rj62k2kjakz2vmpp270carf204qbm5grk8";
> +
> +  goPackagePath = "helm.sh/helm/v3";

I _think_ this is not needed.
