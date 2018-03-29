From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Prosody 0.10.0
Date: Thu, 29 Mar 2018 18:36:34 +0000
Message-ID: <32960.rc178145996@nixpkgs.nixlore.dev>
In-Reply-To: <32960.rc177959905@nixpkgs.nixlore.dev>
References: <32960@nixpkgs.nixlore.dev> <32960.rc177959905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32960#discussion_r178145996
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -61,12 +62,38 @@ let
> [...]
> +
> +    blocklist = mkOption {
> +      type = types.bool;
> +      default = true;
> +      description = "Allow users to block communications with other users";
>      };
>  
> +    vcard = mkOption {

@gnidorah you're welcome, thanks for reviewing. :slightly_smiling_face:
