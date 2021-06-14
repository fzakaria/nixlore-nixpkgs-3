From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add support for burp client/server services
Date: Mon, 14 Jun 2021 12:32:17 +0000
Message-ID: <48762.rc650904331@nixpkgs.nixlore.dev>
In-Reply-To: <48762.patch.8fde142acdb8@nixpkgs.nixlore.dev>
References: <48762@nixpkgs.nixlore.dev> <48762.patch.8fde142acdb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48762#discussion_r650904331
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/burp.nix b/nixos/modules/services/backup/burp.nix
> @@ -0,0 +1,451 @@
> [...]
> +          is attempted.
> +          Backup frequency is still determined by the server, this
> +          controls only how often the client tries.
> +        '';
> +      };
> +
> +      port = mkOption {
> +        type = types.int;

```suggestion
        type = types.port;
```
