From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-26.05] cloud-hypervisor: add knownVulnerabilities
Date: Wed, 16 Dec 2026 14:32:48 +0000
Message-ID: <603035.rc4947527513@nixpkgs.nixlore.dev>
In-Reply-To: <603035.rc4940834950@nixpkgs.nixlore.dev>
References: <603035@nixpkgs.nixlore.dev> <603035.rc4940834950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603035#discussion_r4947527513
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloud-hypervisor/package.nix b/pkgs/by-name/cl/cloud-hypervisor/package.nix
> @@ -72,5 +72,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
>        "riscv64-linux"
>        "x86_64-linux"
>      ];
> +    meta.knownVulnerabilities = [

Thanks 🤦🏼
