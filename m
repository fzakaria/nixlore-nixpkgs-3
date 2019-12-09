From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/slim: reintroduce
Date: Mon, 09 Dec 2019 23:15:40 +0000
Message-ID: <75389.rc355737675@nixpkgs.nixlore.dev>
In-Reply-To: <75389.patch.8a54abc4a0e8@nixpkgs.nixlore.dev>
References: <75389@nixpkgs.nixlore.dev> <75389.patch.8a54abc4a0e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75389#discussion_r355737675
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
> @@ -321,14 +321,15 @@ in
>          execCmd = mkOption {
>            type = types.str;
>            example = literalExample ''
> -            "''${pkgs.lightdm}/bin/lightdm"
> +            "''${pkgs.slim}/bin/slim"

Let’s keep it on the down low.

```suggestion
            "''${pkgs.lightdm}/bin/lightdm"
```
