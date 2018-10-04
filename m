From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/83] tree-wide: /var/run -> /run [WIP]
Date: Thu, 04 Oct 2018 07:19:27 +0000
Message-ID: <47856.rc222559811@nixpkgs.nixlore.dev>
In-Reply-To: <47856.patch.b4f0a7c2fbb8@nixpkgs.nixlore.dev>
References: <47856@nixpkgs.nixlore.dev> <47856.patch.b4f0a7c2fbb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47856#discussion_r222559811
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/xonsh.nix b/nixos/modules/programs/xonsh.nix
> @@ -50,7 +50,7 @@ in
>  
>      environment.shells =
>        [ "/run/current-system/sw/bin/xonsh"
> -        "/var/run/current-system/sw/bin/xonsh"
> +        "/run/current-system/sw/bin/xonsh"

same here.
