From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] `rocmPackages_10`: package set init for 10.0
Date: Fri, 11 Dec 2026 14:35:21 +0000
Message-ID: <598757.rc4889139801@nixpkgs.nixlore.dev>
In-Reply-To: <598757.patch.e9d2c51f2bf9@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev> <598757.patch.e9d2c51f2bf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757#discussion_r4889139801
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211143521.cBFXaY5HVPA0YM8kFMvvPW7vgOPevDjrK5YZ4_hVqBQ@z>

> diff --git a/pkgs/development/rocm-modules/10/rccl/default.nix b/pkgs/development/rocm-modules/10/rccl/default.nix
> @@ -9,7 +9,6 @@
>    rocm-core,
>    pkg-config,
>    clr,

TODO: follow up PR to enable `rocshmem` integration for `rccl`
