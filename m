From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lidarr: 3.1.6.5079 -> 4.0.0.5292
Date: Thu, 17 Dec 2026 06:16:03 +0000
Message-ID: <603185.rc4958064345@nixpkgs.nixlore.dev>
In-Reply-To: <603185.rc4950527351@nixpkgs.nixlore.dev>
References: <603185@nixpkgs.nixlore.dev> <603185.rc4950527351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603185#discussion_r4958064345
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lidarr/package.nix b/pkgs/by-name/li/lidarr/package.nix
> @@ -9,7 +9,7 @@
>    fetchYarnDeps,
>    yarnConfigHook,
>    yarnBuildHook,
> -  nodejs-slim_24,
> +  nodejs-slim,

OK, no strong preference here, just a drive-by cleanup. I've put it back to how it was.
