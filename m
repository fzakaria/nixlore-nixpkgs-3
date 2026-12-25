From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] source2viewer-cli: fix build with .NET 11.0.1, add darwin support
Date: Fri, 25 Dec 2026 23:54:20 +0000
Message-ID: <604962.rc5057760143@nixpkgs.nixlore.dev>
In-Reply-To: <604962.rc5049651555@nixpkgs.nixlore.dev>
References: <604962@nixpkgs.nixlore.dev> <604962.rc5049651555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604962#discussion_r5057760143
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/source2viewer-cli/package.nix b/pkgs/by-name/so/source2viewer-cli/package.nix
> @@ -3,7 +3,6 @@
>    buildDotnetModule,
>    dotnetCorePackages,
>    fetchFromGitHub,
> -  nix-update-script,

Done, thanks!
