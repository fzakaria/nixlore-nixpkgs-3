From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katago: init at 1.3.5
Date: Mon, 30 Mar 2020 22:00:33 +0000
Message-ID: <82082.rc400520524@nixpkgs.nixlore.dev>
In-Reply-To: <82082.rc400514733@nixpkgs.nixlore.dev>
References: <82082@nixpkgs.nixlore.dev> <82082.rc400514733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82082#discussion_r400520524
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/katago/default.nix b/pkgs/games/katago/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +, libGL_driver ? null
> +, opencl-headers ? null
> +, ocl-icd ? null
> +, gperftools ? null
> +, cudaSupport ? false
> +, useTcmalloc ? true}:
> +
> +assert !cudaSupport || (

Adjusted.
