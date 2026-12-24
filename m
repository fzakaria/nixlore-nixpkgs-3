From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] source2viewer-cli: fix build with .NET 11.0.1, add darwin support
Date: Thu, 24 Dec 2026 19:37:41 +0000
Message-ID: <604962.rc5049651555@nixpkgs.nixlore.dev>
In-Reply-To: <604962.patch.b60c3c7fe65c@nixpkgs.nixlore.dev>
References: <604962@nixpkgs.nixlore.dev> <604962.patch.b60c3c7fe65c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604962#discussion_r5049651555
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224193741.IK_4aGv4KLsSAO-Lz1fIpamPBN0wZdioZuIbrBcueJU@z>

> diff --git a/pkgs/by-name/so/source2viewer-cli/package.nix b/pkgs/by-name/so/source2viewer-cli/package.nix
> @@ -3,7 +3,6 @@
>    buildDotnetModule,
>    dotnetCorePackages,
>    fetchFromGitHub,
> -  nix-update-script,

nit: Could you move this cleanup into a separate commit? It's unrelated to Darwin support
