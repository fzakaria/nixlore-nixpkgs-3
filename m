From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactoring nixpkgs using nixpkgs-fmt
Date: Wed, 08 Apr 2020 02:44:16 +0000
Message-ID: <84122.rc405226518@nixpkgs.nixlore.dev>
In-Reply-To: <84122@nixpkgs.nixlore.dev>
References: <84122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84122#discussion_r405226518
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
> @@ -51,21 +51,22 @@ in {
> [...]
>        ''
>          {
>            imports = [ <nixpkgs/nixos/modules/virtualisation/amazon-image.nix> ];
>            ${optionalString config.ec2.hvm ''
> -            ec2.hvm = true;
> -          ''}
> +        ec2.hvm = true;
> +      ''}

should be indented
