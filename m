From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ksonnet: init at v0.11.0
Date: Wed, 27 Jun 2018 14:07:32 +0000
Message-ID: <42596.rc198508499@nixpkgs.nixlore.dev>
In-Reply-To: <42596.patch.cfdfec626630@nixpkgs.nixlore.dev>
References: <42596@nixpkgs.nixlore.dev> <42596.patch.cfdfec626630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42596#discussion_r198508499
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/ksonnet/default.nix b/pkgs/applications/networking/cluster/ksonnet/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "0z7gkgcsiclm72bznmzv5jcgx5rblndcsiqc0r2mwhxhmv19bs04";
> +  };
> +
> +  goPackagePath = "github.com/ksonnet/ksonnet";
> +
> +  meta = {
> +    description = "A CLI-supported framework that streamlines writing and deployment of Kubernetes configurations to multiple clusters. ";

No dot and space at the end of the line
