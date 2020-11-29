From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nicotine-plus: 1.4.1 -> unstable-2020-05-24
Date: Sun, 29 Nov 2020 02:42:09 +0000
Message-ID: <86683.rc532133548@nixpkgs.nixlore.dev>
In-Reply-To: <86683.patch.d4940ee4afd0@nixpkgs.nixlore.dev>
References: <86683@nixpkgs.nixlore.dev> <86683.patch.d4940ee4afd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86683#discussion_r532133548
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/soulseek/nicotine-plus/default.nix b/pkgs/applications/networking/soulseek/nicotine-plus/default.nix
> @@ -1,44 +1,116 @@
> [...]
> +    license = [
> +      # Main license
> +      lib.licenses.gpl3Plus
> +      # Per sounds/default/license.txt
> +      lib.licenses.cc0
> +    ];
> +    maintainers = with lib.maintainers; [ klntsky emily ];
> +    platforms = lib.platforms.unix;

```suggestion
      licenses.gpl3Plus
      # Per sounds/default/license.txt
      licenses.cc0
    ];
    maintainers = with maintainers; [ klntsky emily ];
    platforms = platforms.unix;
```
