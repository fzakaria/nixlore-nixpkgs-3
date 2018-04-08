From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heptio-ark: init at 0.7.1
Date: Sun, 08 Apr 2018 07:49:32 +0000
Message-ID: <38423.rc179938886@nixpkgs.nixlore.dev>
In-Reply-To: <38423.patch.2e1c5c00c7a8@nixpkgs.nixlore.dev>
References: <38423@nixpkgs.nixlore.dev> <38423.patch.2e1c5c00c7a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38423#discussion_r179938886
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/heptio-ark/default.nix b/pkgs/applications/networking/cluster/heptio-ark/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    rev = "v${version}";
> +    owner = "heptio";
> +    repo = "ark";
> +    sha256 = "0j3x9zxcffxhlw0fxq2cw9ph37bqw90cbmf9xshmnj8yl9rbxp7y";
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = "A utility for managing disaster recovery, specifically for your Kubernetes cluster resources and persistent volumes.";

No dot at the end of a description
