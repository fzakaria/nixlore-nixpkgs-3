From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/etesync-dav: init module
Date: Sat, 04 Apr 2020 08:52:37 +0000
Message-ID: <83479.rc403445010@nixpkgs.nixlore.dev>
In-Reply-To: <83479.rc402250339@nixpkgs.nixlore.dev>
References: <83479@nixpkgs.nixlore.dev> <83479.rc402250339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83479#discussion_r403445010
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/etesync-dav.nix b/nixos/modules/services/misc/etesync-dav.nix
> @@ -0,0 +1,94 @@
> [...]
> +      host = mkOption {
> +        type = types.str;
> +        default = "localhost";
> +        description = "The server host address.";
> +      };
> +
> +      port = mkOption {
> +        type = types.int;

Good catch!
