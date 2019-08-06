From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Surf display kiosk session
Date: Tue, 06 Aug 2019 09:44:34 +0000
Message-ID: <65860.rc310974549@nixpkgs.nixlore.dev>
In-Reply-To: <65860.rc310667214@nixpkgs.nixlore.dev>
References: <65860@nixpkgs.nixlore.dev> <65860.rc310667214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65860#discussion_r310974549
X-GitHub-Login: etu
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

@talyz Since it's already merged I'm not going to make changes here. And it's already changed to use `<litteral>man 1 xset</litteral>`, so it should be good enough I think. If you don't agree you can make a PR to change that :)
