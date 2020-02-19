From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teamspeak_server: 3.10.2 -> 3.11.0
Date: Wed, 19 Feb 2020 21:13:22 +0000
Message-ID: <78831.rc381547620@nixpkgs.nixlore.dev>
In-Reply-To: <78831.patch.6cce6a3102fe@nixpkgs.nixlore.dev>
References: <78831@nixpkgs.nixlore.dev> <78831.patch.6cce6a3102fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78831#discussion_r381547620
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/teamspeak/server.nix b/pkgs/applications/networking/instant-messengers/teamspeak/server.nix
> @@ -4,12 +4,12 @@ let
> [...]
> +  version = "3.11.0";
>  
>    src = fetchurl {
>      url = "https://files.teamspeak-services.com/releases/server/${version}/teamspeak3-server_linux_${arch}-${version}.tar.bz2";
>      sha256 = if stdenv.is64bit
> -      then "03c717qjlbym02nwy82l6jhrkbidsdm1jv5k8p3c10p6a46jy9nl"
> +      then "18hsr119dq46rvhz5sb9snn2gfxwiig37g6bfzk24x6wlga3xihq"
>        else "1ay0lmbv2rw9klz289yg0hhsac83kfzzlbwwhjpi28xndl2lq4bf";

```suggestion
      else "1lyazw328azi0asvgvcsxglc1saqih6ss0g8pc8f5pzqngk9p953";
```
You need to update the hash for x86 too.
