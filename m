From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mgba: 0.10.5 -> 0.11.0
Date: Thu, 24 Dec 2026 06:44:04 +0000
Message-ID: <606794.rc5043137691@nixpkgs.nixlore.dev>
In-Reply-To: <606794.patch.c0f0d3ef6faf@nixpkgs.nixlore.dev>
References: <606794@nixpkgs.nixlore.dev> <606794.patch.c0f0d3ef6faf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606794#discussion_r5043137691
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mg/mgba/package.nix b/pkgs/by-name/mg/mgba/package.nix
> @@ -1,43 +1,36 @@
> [...]
> -  cmake,
> +  stdenv,
>    fetchFromGitHub,
> -  ffmpeg,
> +  cmake,
>    discord-rpc,
> -  libedit,
> +  json_c,

would it be worth making this a feature flag like the discordRPC one? given it can be disabled.
