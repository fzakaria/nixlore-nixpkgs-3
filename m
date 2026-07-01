From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jujutsu: init
Date: Wed, 01 Jul 2026 00:30:41 +0000
Message-ID: <537239.rc3502567157@nixpkgs.nixlore.dev>
In-Reply-To: <537239.patch.299d9bd21bdd@nixpkgs.nixlore.dev>
References: <537239@nixpkgs.nixlore.dev> <537239.patch.299d9bd21bdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537239#discussion_r3502567157
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260701003041.3WjG0SuI2FhGUaJvdKXy7NHCbze0POcS2A9Z2_IAI2w@z>

> diff --git a/nixos/modules/programs/jujutsu.nix b/nixos/modules/programs/jujutsu.nix
> @@ -0,0 +1,67 @@
> [...]
> +    versionAtLeast
> +    ;
> +in
> +{
> +  meta.maintainers = pkgs.jujutsu.meta.maintainers;
> +
> +  options.programs.jujutsu = {
> +    enable = mkEnableOption "`jujutsu`, a powerful Git-compatible VCS";

Maybe add a `package` option?
