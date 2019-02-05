From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/coredns: init
Date: Tue, 05 Feb 2019 13:24:16 +0000
Message-ID: <54931.rc253860167@nixpkgs.nixlore.dev>
In-Reply-To: <54931.patch.488ce53e5831@nixpkgs.nixlore.dev>
References: <54931@nixpkgs.nixlore.dev> <54931.patch.488ce53e5831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54931#discussion_r253860167
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/coredns.nix b/nixos/modules/services/networking/coredns.nix
> @@ -0,0 +1,50 @@
> [...]
> +      default = "";
> +      example = ''
> +        . {
> +          whoami
> +        }
> +      '';
> +      type = types.lines;
> +      description = "Verbatim Corefile to use. See https://coredns.io/manual/toc/#configuration for details.";

`<link xlink:href="https://example.com"/>`
