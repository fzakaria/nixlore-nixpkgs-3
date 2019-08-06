From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Surf display kiosk session
Date: Tue, 06 Aug 2019 12:59:13 +0000
Message-ID: <65860.rc311047250@nixpkgs.nixlore.dev>
In-Reply-To: <65860.rc310667214@nixpkgs.nixlore.dev>
References: <65860@nixpkgs.nixlore.dev> <65860.rc310667214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65860#discussion_r311047250
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/surf-display.nix b/nixos/modules/services/x11/desktop-managers/surf-display.nix
> @@ -0,0 +1,127 @@
> [...]
> +        '';
> +      };
> +
> +      screensaverSettings = mkOption {
> +        type = types.string;
> +        default = "";
> +        description = ''
> +          Screensaver settings, see "man 1 xset" for possible options.

Yeah, I figured if anything this could be fixed in a small commit direct to master - it's not worth opening a PR over. :)
