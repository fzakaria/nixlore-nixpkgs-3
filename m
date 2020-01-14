From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/roundcube: security improvements
Date: Tue, 14 Jan 2020 01:00:22 +0000
Message-ID: <77532.rc366107529@nixpkgs.nixlore.dev>
In-Reply-To: <77532.patch.b5d692e12336@nixpkgs.nixlore.dev>
References: <77532@nixpkgs.nixlore.dev> <77532.patch.b5d692e12336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77532#discussion_r366107529
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/roundcube.nix b/nixos/modules/services/mail/roundcube.nix
> @@ -44,7 +46,9 @@ in
>        username = mkOption {
>          type = types.str;
>          default = "roundcube";
> -        description = "Username for the postgresql connection";
> +        description = "Username for the postgresql connection.

Please use multiline strings here.
