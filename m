From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/mailman: lots of big improvements
Date: Thu, 30 Jan 2020 16:56:36 +0000
Message-ID: <77444.rc373071092@nixpkgs.nixlore.dev>
In-Reply-To: <77444.rc367707579@nixpkgs.nixlore.dev>
References: <77444@nixpkgs.nixlore.dev> <77444.rc367707579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77444#discussion_r373071092
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/mailman.nix b/nixos/modules/services/mail/mailman.nix
> @@ -120,174 +122,267 @@ in {
> [...]
> +          '';
> +        };
> +      };
> +
> +      extraConfig = mkOption {
> +        type = types.lines;
> +        default = "";
> +        description = "Extra lines for the mailman configuration file";

Agreed; removed.
