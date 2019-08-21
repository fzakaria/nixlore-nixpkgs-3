From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gnome-terminal: init
Date: Wed, 21 Aug 2019 20:07:25 +0000
Message-ID: <66990.rc316378498@nixpkgs.nixlore.dev>
In-Reply-To: <66990.patch.4a46140d29bd@nixpkgs.nixlore.dev>
References: <66990@nixpkgs.nixlore.dev> <66990.patch.4a46140d29bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66990#discussion_r316378498
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gnome-terminal.nix b/nixos/modules/programs/gnome-terminal.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +with lib;
> +
> +let
> +
> +  cfg = config.programs.gnome-terminal;
> +
> +  vteInitSnippet = ''

Drop this.
