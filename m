From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dde-daemon: init
Date: Mon, 15 Apr 2019 00:49:21 +0000
Message-ID: <59520.rc275183521@nixpkgs.nixlore.dev>
In-Reply-To: <59520.rc275179175@nixpkgs.nixlore.dev>
References: <59520@nixpkgs.nixlore.dev> <59520.rc275179175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59520#discussion_r275183521
X-GitHub-Login: romildo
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

Done.
