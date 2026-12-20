From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.shiny: 1.9.0 -> 1.11.0
Date: Sun, 20 Dec 2026 16:26:28 +0000
Message-ID: <604849.rc4993900738@nixpkgs.nixlore.dev>
In-Reply-To: <604849.patch.02ea238010c0@nixpkgs.nixlore.dev>
References: <604849@nixpkgs.nixlore.dev> <604849.patch.02ea238010c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604849#discussion_r4993900738
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220162628.26gNhb0tFJYQCqmBgHAqgjMDEKGKKxYrs8RxZnOJFKM@z>

> diff --git a/pkgs/development/python-modules/shiny/default.nix b/pkgs/development/python-modules/shiny/default.nix
> @@ -77,6 +79,7 @@ buildPythonPackage (finalAttrs: {
>      packaging
>      platformdirs
>      prompt-toolkit
> +    pyarrow

I think `pyarrow` should be in `nativeCheckInputs`
