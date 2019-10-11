From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discord-canary: 0.0.96 -> 0.0.97
Date: Fri, 11 Oct 2019 17:55:17 +0000
Message-ID: <70978.rc334107545@nixpkgs.nixlore.dev>
In-Reply-To: <70978.patch.ad6e1e4fabba@nixpkgs.nixlore.dev>
References: <70978@nixpkgs.nixlore.dev> <70978.patch.ad6e1e4fabba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70978#discussion_r334107545
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
> @@ -27,10 +27,10 @@ in {
> [...]
>      binaryName = "DiscordCanary";
>      desktopName = "Discord Canary";
> -    version = "0.0.96";
> +    version = "0.0.97";
>      src = fetchurl {
> -      url = "https://dl-canary.discordapp.net/apps/linux/0.0.96/discord-canary-0.0.96.tar.gz";
> -      sha256 = "1fxyh9v5xglwbgr5sidn0cv70qpzcd2q240wsv87k3nawhvfcwsp";
> +      url = "https://dl-canary.discordapp.net/apps/linux/0.0.97/discord-canary-0.0.97.tar.gz";

make bumping it easier
```suggestion
      url = "https://dl-canary.discordapp.net/apps/linux/${version}/discord-canary-${version}.tar.gz";
```
