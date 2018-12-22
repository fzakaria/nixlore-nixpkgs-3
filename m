From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-ecs-cli: init at 1.12.1
Date: Sat, 22 Dec 2018 11:32:04 +0000
Message-ID: <52605.rc243734237@nixpkgs.nixlore.dev>
In-Reply-To: <52605.patch.8cb8b2be91c4@nixpkgs.nixlore.dev>
References: <52605@nixpkgs.nixlore.dev> <52605.patch.8cb8b2be91c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52605#discussion_r243734237
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/amazon-ecs-cli/default.nix b/pkgs/tools/virtualization/amazon-ecs-cli/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, fetchurl}:
> +
> +stdenv.mkDerivation rec {
> +  name = "amazon-ecs-cli";

You need to add `version` to `name` explicitly
