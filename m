From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Replace several activation script snippets with declarative configuration
Date: Sun, 30 Sep 2018 21:42:43 +0000
Message-ID: <47563.rc221474499@nixpkgs.nixlore.dev>
In-Reply-To: <47563.patch.b63f65aea0de@nixpkgs.nixlore.dev>
References: <47563@nixpkgs.nixlore.dev> <47563.patch.b63f65aea0de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47563#discussion_r221474499
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/activation-script.nix b/nixos/modules/system/activation/activation-script.nix
> @@ -128,14 +128,6 @@ in
>        ''
>          # Various log/runtime directories.
>  
> -        mkdir -m 0755 -p /run/nix/current-load # for distributed builds

This isn't done anywhere else is it?
