From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Discord: 0.0.8 -> 0.0.9
Date: Tue, 12 Mar 2019 19:04:15 +0000
Message-ID: <57528.rc264839064@nixpkgs.nixlore.dev>
In-Reply-To: <57528.patch.170aee77a73c@nixpkgs.nixlore.dev>
References: <57528@nixpkgs.nixlore.dev> <57528.patch.170aee77a73c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57528#discussion_r264839064
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
> @@ -7,12 +7,12 @@
>  stdenv.mkDerivation rec {
>  
>      pname = "discord";
> -    version = "0.0.8";
> +    version = "0.0.9";
>      name = "${pname}-${version}";

```suggestion
```
This is done automatically now.
