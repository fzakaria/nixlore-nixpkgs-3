From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] aarch64: ZHF for aarch64 (1/??)
Date: Mon, 10 Dec 2018 19:56:14 +0000
Message-ID: <51813.rc240357771@nixpkgs.nixlore.dev>
In-Reply-To: <51813.rc240088623@nixpkgs.nixlore.dev>
References: <51813@nixpkgs.nixlore.dev> <51813.rc240088623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51813#discussion_r240357771
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/aerospike.nix b/nixos/modules/services/databases/aerospike.nix
> @@ -42,7 +42,11 @@ in
>        enable = mkEnableOption "Aerospike server";
>  
>        package = mkOption {
> -        default = pkgs.aerospike;
> +        default =

Right! I knew there was a way, but completely forgot what it was. Thanks!
