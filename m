From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] `rocmPackages_10`: package set init for 10.0
Date: Mon, 07 Dec 2026 13:58:20 +0000
Message-ID: <598757.rc4826366859@nixpkgs.nixlore.dev>
In-Reply-To: <598757.patch.7f0ca228b018@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev> <598757.patch.7f0ca228b018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757#discussion_r4826366859
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207135820.iYy6FE6VzFO5ROaxIZyvHtsZqpf7nrUHyousDj1Tz2I@z>

> diff --git a/pkgs/development/rocm-modules/10/rocsolver/default.nix b/pkgs/development/rocm-modules/10/rocsolver/default.nix
> @@ -15,29 +15,14 @@
>    lapack-reference,
>    buildTests ? false,
>    buildBenchmarks ? false,
> -  gpuTargets ? (

Dropped to let configure step do the testing and avoid needing to update this list each update.
