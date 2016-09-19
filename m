From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] MongoDB service: switch configuration format to YAML
Date: Mon, 19 Sep 2016 10:40:23 +0000
Message-ID: <18574.rc79365048@nixpkgs.nixlore.dev>
In-Reply-To: <18574.rc79351151@nixpkgs.nixlore.dev>
References: <18574@nixpkgs.nixlore.dev> <18574.rc79351151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18574#discussion_r79365048
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mongodb.nix b/nixos/modules/services/databases/mongodb.nix
> @@ -12,13 +12,11 @@ let
>  
>    mongoCnf = pkgs.writeText "mongodb.conf"

Upstream [documentation](https://docs.mongodb.com/manual/reference/configuration-options/#use-the-configuration-file) uses `.conf` files.
Do you think we should change to `.yaml` anyway?
