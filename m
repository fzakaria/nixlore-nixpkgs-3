From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] `rocmPackages_10`: package set init for 10.0
Date: Wed, 09 Dec 2026 04:09:23 +0000
Message-ID: <598757.rc4851484923@nixpkgs.nixlore.dev>
In-Reply-To: <598757.rc4826104217@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev> <598757.rc4826104217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757#discussion_r4851484923
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209040923.nUxhZVTK5UgI3JazdQ0moG1_Dol6ia53IOixqDARH7E@z>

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

nooo 908 my beloved
