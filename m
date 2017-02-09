From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] Finer-grained firewall: allow specific hosts, in particular to SSH
Date: Thu, 09 Feb 2017 16:14:20 +0000
Message-ID: <22586.rc100343284@nixpkgs.nixlore.dev>
In-Reply-To: <22586.rc100327050@nixpkgs.nixlore.dev>
References: <22586@nixpkgs.nixlore.dev> <22586.rc100327050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22586#discussion_r100343284
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
> @@ -493,6 +510,51 @@ in
> [...]
> +                default = null;
> +                example = ["tcp"];
> +                description = "Protocol used.";
> +           };
> +           sport = mkOption {
> +                type = types.nullOr types.string;
> +                default = null;
> +                example = null;

Done!
