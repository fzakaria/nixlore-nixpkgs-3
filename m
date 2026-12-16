From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amd-debug-tools: 0.2.22 -> 0.3.2
Date: Wed, 16 Dec 2026 00:34:42 +0000
Message-ID: <602884.rc4939043817@nixpkgs.nixlore.dev>
In-Reply-To: <602884.patch.c48114ee2f99@nixpkgs.nixlore.dev>
References: <602884@nixpkgs.nixlore.dev> <602884.patch.c48114ee2f99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602884#discussion_r4939043817
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216003442.AoFPs1Ng61IZ6bPPIr_MWocH9N3JX-9vR6xEGVsENlk@z>

> diff --git a/pkgs/by-name/am/amd-debug-tools/package.nix b/pkgs/by-name/am/amd-debug-tools/package.nix
> @@ -32,6 +32,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
>      pyudev
>      seaborn
>      tabulate
> +    plotly
> +    textual

pls keep this list alphabetized
