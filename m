From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Matomo archive processing service
Date: Sun, 25 Nov 2018 11:03:55 +0000
Message-ID: <47747.rc236068974@nixpkgs.nixlore.dev>
In-Reply-To: <47747.patch.959ba6f05537@nixpkgs.nixlore.dev>
References: <47747@nixpkgs.nixlore.dev> <47747.patch.959ba6f05537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47747#discussion_r236068974
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/matomo.nix b/nixos/modules/services/web-apps/matomo.nix
> @@ -36,7 +36,7 @@ in {
>  
>        package = mkOption {
>          type = types.package;
> -        description = "Matomo package to use";
> +        description = "matomo package to use";

Meh.. it's a descriptive text, not a variable. So it feels nicer to stay close to upstream name `Matomo` with the caps.

See https://nixos.org/nixos/options.html#programs.java.package for example
