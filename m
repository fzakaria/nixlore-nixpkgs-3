From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] `rocmPackages_10`: package set init for 10.0
Date: Wed, 16 Dec 2026 09:49:31 +0000
Message-ID: <598757.rc4943775497@nixpkgs.nixlore.dev>
In-Reply-To: <598757.patch.c0c917467a5f@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev> <598757.patch.c0c917467a5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757#discussion_r4943775497
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216094931.sFgqVpjarDT9lkCsWpCZ9-p6VrO_aaA8fIK_oBnTab0@z>

> diff --git a/pkgs/development/rocm-modules/10/llvm/default.nix b/pkgs/development/rocm-modules/10/llvm/default.nix
> @@ -423,57 +351,25 @@ overrideLlvmPackagesRocm (s: {
> [...]
> -            hash = "sha256-OsarDZXuJ5vAXTP4i0NBUeK/r6tQPumaqmMWkf29UtM=";
> -            url = "https://github.com/GZGavinZhao/rocm-llvm-project/commit/c7de294b0d1d25f277f9d1cbb2c9e09c7600e210.patch";
> -            relative = "clang";
> -          })
> -        ];
> +        patches =
> +          [ ]
> +          ++ old.patches

```suggestion
          old.patches
```
