From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/83] tree-wide: /var/run -> /run [WIP]
Date: Thu, 04 Oct 2018 07:19:19 +0000
Message-ID: <47856.rc222559784@nixpkgs.nixlore.dev>
In-Reply-To: <47856.patch.cab09eded687@nixpkgs.nixlore.dev>
References: <47856@nixpkgs.nixlore.dev> <47856.patch.cab09eded687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47856#discussion_r222559784
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
> @@ -176,7 +176,7 @@ in
>  
>      environment.shells = [
>        "/run/current-system/sw/bin/fish"
> -      "/var/run/current-system/sw/bin/fish"
> +      "/run/current-system/sw/bin/fish"

same here.
