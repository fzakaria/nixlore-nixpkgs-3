From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gz-tools: set setup-hook for plugins; sdformat: init at 16.1.0
Date: Sun, 04 Oct 2026 04:04:34 +0000
Message-ID: <432526.rc4176072990@nixpkgs.nixlore.dev>
In-Reply-To: <432526.patch.84421d75954c@nixpkgs.nixlore.dev>
References: <432526@nixpkgs.nixlore.dev> <432526.patch.84421d75954c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432526#discussion_r4176072990
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261004040434.114KMGhaVsRv-55ms83HkYU8F7Lv2_6tRc63xSjbJ48@z>

> diff --git a/pkgs/by-name/sd/sdformat/package.nix b/pkgs/by-name/sd/sdformat/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    (lib.cmakeBool "USE_INTERNAL_URDF" true)
> +    (lib.cmakeBool "BUILD_TESTING" true)
> +  ];
> +
> +  separateDebugInfo = true;
> +
> +  strictDeps = true;
> +

Add update script.
