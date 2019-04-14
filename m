From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dde-daemon: init
Date: Sun, 14 Apr 2019 23:24:01 +0000
Message-ID: <59520.rc275179175@nixpkgs.nixlore.dev>
In-Reply-To: <59520.patch.46a4e92d928f@nixpkgs.nixlore.dev>
References: <59520@nixpkgs.nixlore.dev> <59520.patch.46a4e92d928f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59520#discussion_r275179175
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/deepin/dde-daemon.nix b/nixos/modules/services/desktops/deepin/dde-daemon.nix
> @@ -0,0 +1,41 @@
> [...]
> +  ###### interface
> +
> +  options = {
> +
> +    services.deepin.dde-daemon = {
> +
> +      enable = lib.mkEnableOption
> +        "User, group, and systemd and dbus services for the Deepin Desktop Environment daemon";

```suggestion
        "A daemon for handling Deepin Desktop Environment session settings";
```

Or anything that's less specific on implementation details.
