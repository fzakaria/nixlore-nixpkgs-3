From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update: easyjson, hydron, meguca, nodePackages: meguca; Improve: quicktemplate
Date: Fri, 03 Aug 2018 14:33:50 +0000
Message-ID: <43792.rc207564464@nixpkgs.nixlore.dev>
In-Reply-To: <43792.patch.d49b5bdfb9f7@nixpkgs.nixlore.dev>
References: <43792@nixpkgs.nixlore.dev> <43792.patch.d49b5bdfb9f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43792#discussion_r207564464
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/hydron.nix b/nixos/modules/services/web-servers/hydron.nix
> @@ -30,6 +30,7 @@ in with lib; {
>      password = mkOption {
>        type = types.str;
>        default = "hydron";
> +      defaultText = "hydron";

Not needed, will use `default` as text by default.
