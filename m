From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Support building putty for windows
Date: Wed, 08 Aug 2018 19:27:30 +0000
Message-ID: <44632.rc208705675@nixpkgs.nixlore.dev>
In-Reply-To: <44632.patch.9cee386f38cf@nixpkgs.nixlore.dev>
References: <44632@nixpkgs.nixlore.dev> <44632.patch.9cee386f38cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44632#discussion_r208705675
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/windows/default.nix b/pkgs/os-specific/windows/default.nix
> @@ -0,0 +1,29 @@
> +{ newScope, crossLibcStdenv }: let

FWIW darwin's went in `pkgs/top-level/darwin-packages.nix` but used to be in `pkgs/os-specific/darwin/default.nix`. I'm not sure which I like better; I think @LnL7 made the switch?
