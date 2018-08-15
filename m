From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] endgame-singularity: init at 0.30c
Date: Wed, 15 Aug 2018 10:38:12 +0000
Message-ID: <45057.rc210230498@nixpkgs.nixlore.dev>
In-Reply-To: <45057.patch.46fcc119e44a@nixpkgs.nixlore.dev>
References: <45057@nixpkgs.nixlore.dev> <45057.patch.46fcc119e44a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45057#discussion_r210230498
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/endgame-singularity/default.nix b/pkgs/games/endgame-singularity/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +python2Packages.buildPythonApplication rec {
> +  pname = "endgame-singularity";
> +  version = "0.30c";
> +  format = "other";
> +
> +  srcs =
> +    [

Small style nitpick: I'd prefer if you included the opening ´[` in the line before. So `srcs = [`. But since we don't have an official style guide and pretty much anybody just does whatever they want, you can keep it the way it is if you prefer.
