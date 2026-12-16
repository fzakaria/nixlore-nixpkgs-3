From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lidarr: 3.1.6.5079 -> 4.0.0.5292
Date: Wed, 16 Dec 2026 21:55:35 +0000
Message-ID: <603185.rc4953831392@nixpkgs.nixlore.dev>
In-Reply-To: <603185.rc4950527351@nixpkgs.nixlore.dev>
References: <603185@nixpkgs.nixlore.dev> <603185.rc4950527351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603185#discussion_r4953831392
X-GitHub-Login: connor-grady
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

Yes, currently, but they are different long term. And it's not really related to the rest of the update commit.
