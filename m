From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Surf display kiosk session
Date: Mon, 05 Aug 2019 15:38:15 +0000
Message-ID: <65860.rc310667214@nixpkgs.nixlore.dev>
In-Reply-To: <65860.patch.792da0c4d4c0@nixpkgs.nixlore.dev>
References: <65860@nixpkgs.nixlore.dev> <65860.patch.792da0c4d4c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65860#discussion_r310667214
X-GitHub-Login: worldofpeace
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

```suggestion
          Screensaver settings, see </literal>man 1 xset</literal> for possible options.
```
