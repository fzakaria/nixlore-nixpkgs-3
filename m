From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/coredns: init
Date: Sun, 03 Feb 2019 19:36:18 +0000
Message-ID: <54931.rc253315856@nixpkgs.nixlore.dev>
In-Reply-To: <54931.patch.488ce53e5831@nixpkgs.nixlore.dev>
References: <54931@nixpkgs.nixlore.dev> <54931.patch.488ce53e5831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54931#discussion_r253315856
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/coredns.nix b/nixos/modules/services/networking/coredns.nix
> @@ -0,0 +1,59 @@
> [...]
> +      default = "";
> +      example = ''
> +        . {
> +          whoami
> +        }
> +      '';
> +      type = types.lines;
> +      description = "Verbatim Corefile to use";

Can you add a link to the documentation? Also all descriptions should end with a `.`.
