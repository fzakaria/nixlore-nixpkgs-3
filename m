From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bibata-cursors: 0.4.1
Date: Wed, 12 Dec 2018 15:56:45 +0000
Message-ID: <51871.rc241072598@nixpkgs.nixlore.dev>
In-Reply-To: <51871.patch.25d9ce2360b4@nixpkgs.nixlore.dev>
References: <51871@nixpkgs.nixlore.dev> <51871.patch.25d9ce2360b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51871#discussion_r241072598
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/bibata-cursors/default.nix b/pkgs/data/icons/bibata-cursors/default.nix
> @@ -0,0 +1,41 @@
> +{ fetchFromGitHub, gksu, gnome-themes-extra, inkscape, pkgs, stdenv, xcursorgen }:

```suggestion
{ fetchFromGitHub, gnome-themes-extra, inkscape, stdenv, xcursorgen }:
```
Now that you don't need to scope `gksu` anymore. And `pkgs` is not used
