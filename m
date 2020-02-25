From: "kraem" <kraem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-canary: 0.0.98 -> 0.0.99
Date: Tue, 25 Feb 2020 19:30:19 +0000
Message-ID: <79449.rc384078132@nixpkgs.nixlore.dev>
In-Reply-To: <79449.patch.0a4504cca12d@nixpkgs.nixlore.dev>
References: <79449@nixpkgs.nixlore.dev> <79449.patch.0a4504cca12d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79449#discussion_r384078132
X-GitHub-Login: kraem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
> @@ -27,10 +27,10 @@ in {
> [...]
>      binaryName = "DiscordCanary";
>      desktopName = "Discord Canary";
> -    version = "0.0.98";
> +    version = "0.0.99";
>      src = fetchurl {
>        url = "https://dl-canary.discordapp.net/apps/linux/${version}/discord-canary-${version}.tar.gz";
> -      sha256 = "0raqsfakjbcsh7g280yi7sg2jsrmy2q4jldg73wb868z35radld4";
> +      sha256 = "1jld8qimz85g3655210shpyjvmi3rx4lfd6bsj9v8sxxmywyp9ih";

`sha256 = "1zl53vprkwbkfn3v0lddpp1swignqjxksi4qxl5zqj7482j372a4";`
