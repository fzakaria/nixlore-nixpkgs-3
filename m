From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Replace several activation script snippets with declarative configuration
Date: Sun, 30 Sep 2018 21:45:25 +0000
Message-ID: <47563.rc221474597@nixpkgs.nixlore.dev>
In-Reply-To: <47563.rc221474499@nixpkgs.nixlore.dev>
References: <47563@nixpkgs.nixlore.dev> <47563.rc221474499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47563#discussion_r221474597
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/activation-script.nix b/nixos/modules/system/activation/activation-script.nix
> @@ -128,14 +128,6 @@ in
>        ''
>          # Various log/runtime directories.
>  
> -        mkdir -m 0755 -p /run/nix/current-load # for distributed builds

In the commit message it says that this was used in an very old version of nix.
