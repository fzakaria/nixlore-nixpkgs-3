From: "flyfloh" <flyfloh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] forked-daapd: init at 27.2
Date: Fri, 20 Nov 2020 18:34:16 +0000
Message-ID: <85550.rc527897889@nixpkgs.nixlore.dev>
In-Reply-To: <85550.rc527659812@nixpkgs.nixlore.dev>
References: <85550@nixpkgs.nixlore.dev> <85550.rc527659812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85550#discussion_r527897889
X-GitHub-Login: flyfloh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/forked-daapd.nix b/nixos/tests/forked-daapd.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  nodes = {
> +    forked_daapd =
> +      { pkgs, ... }:
> +      {
> +        services.forked-daapd = {
> +          enable = true;
> +          libraryPaths = [ /media/music ];

Fixed
