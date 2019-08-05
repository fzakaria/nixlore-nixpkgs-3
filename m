From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Surf display kiosk session
Date: Mon, 05 Aug 2019 09:16:12 +0000
Message-ID: <65860.rc310509427@nixpkgs.nixlore.dev>
In-Reply-To: <65860.patch.792da0c4d4c0@nixpkgs.nixlore.dev>
References: <65860@nixpkgs.nixlore.dev> <65860.patch.792da0c4d4c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65860#discussion_r310509427
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/surf-display.nix b/nixos/modules/services/x11/desktop-managers/surf-display.nix
> @@ -0,0 +1,125 @@
> [...]
> +        '';
> +      };
> +
> +      hideIdlePointer = mkOption {
> +        type = types.string;
> +        default = "yes";
> +        example = "no";
> +        description = "Hide idle mouse pointer";

```suggestion
        description = "Hide idle mouse pointer.";
```
