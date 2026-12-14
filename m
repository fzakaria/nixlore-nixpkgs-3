From: "mrdev023" <mrdev023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] `rocmPackages_10`: package set init for 10.0
Date: Mon, 14 Dec 2026 12:06:28 +0000
Message-ID: <598757.rc4912691843@nixpkgs.nixlore.dev>
In-Reply-To: <598757.rc4826104217@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev> <598757.rc4826104217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757#discussion_r4912691843
X-GitHub-Login: mrdev023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214120628.kA8zKNj9jH8C73Ph543QJZZvrciuyECSsB2AQTA5ccU@z>

> diff --git a/pkgs/development/rocm-modules/10/composable_kernel/base.nix b/pkgs/development/rocm-modules/10/composable_kernel/base.nix
> @@ -20,11 +20,9 @@
> [...]
>    miOpenReqLibsOnly ? true,
>    withDeprecatedKernels ? false,
> +  dlKernels ? false,
>    gpuTargets ? (
>      clr.localGpuTargets or [
> -      "gfx900"
> -      "gfx906"
> -      "gfx908"

> All good, see the commit in the message you've replied to.

Oups sorry ^^'
