From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/etesync-dav: init module
Date: Sat, 28 Mar 2020 12:26:51 +0000
Message-ID: <83479.rc399656760@nixpkgs.nixlore.dev>
In-Reply-To: <83479.patch.58058515a348@nixpkgs.nixlore.dev>
References: <83479@nixpkgs.nixlore.dev> <83479.patch.58058515a348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83479#discussion_r399656760
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/etesync-dav.nix b/nixos/modules/services/misc/etesync-dav.nix
> @@ -0,0 +1,69 @@
> [...]
> +        defaultText = literalExample "pkgs.etesync-dav";
> +        description = "The package to use for the etesync-dav service.";
> +      };
> +
> +      host = mkOption {
> +        type = types.str;
> +        default = "localhost";
> +        description = "etesync-dav host";

Please be consistent with use of `.` in `description` field.
