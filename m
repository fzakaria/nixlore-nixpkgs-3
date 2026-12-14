From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] `rocmPackages_10`: package set init for 10.0
Date: Mon, 14 Dec 2026 12:00:56 +0000
Message-ID: <598757.rc4912627743@nixpkgs.nixlore.dev>
In-Reply-To: <598757.rc4826104217@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev> <598757.rc4826104217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757#discussion_r4912627743
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214120056.73DJNoMLCBQTPeomGQ1L4DkokPf-1vFANF7PAxvt4aE@z>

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

All good, see the commit in the message you've replied to.
