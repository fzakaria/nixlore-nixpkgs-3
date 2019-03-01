From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gnome-settings-daemon: init
Date: Fri, 01 Mar 2019 19:49:47 +0000
Message-ID: <56562.rc261736275@nixpkgs.nixlore.dev>
In-Reply-To: <56562.patch.5ce2eba776bb@nixpkgs.nixlore.dev>
References: <56562@nixpkgs.nixlore.dev> <56562.patch.5ce2eba776bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56562#discussion_r261736275
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/gnome3/gnome-settings-daemon.nix b/nixos/modules/services/desktops/gnome3/gnome-settings-daemon.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  options = {
> +
> +    services.gnome3.gnome-settings-daemon = {
> +
> +      enable = mkEnableOption "GNOME Settings Daemon.";
> +
> +      # They're many forks of gnome-settings-daemon

I apologize for the inane grammar nitpicking but:

```suggestion
      # There are many forks of gnome-settings-daemon
```
