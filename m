From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python: add mesonpep517 as build system
Date: Mon, 04 Nov 2019 16:40:40 +0000
Message-ID: <72784.rc342149806@nixpkgs.nixlore.dev>
In-Reply-To: <72784.patch.ef8ce71aa9f5@nixpkgs.nixlore.dev>
References: <72784@nixpkgs.nixlore.dev> <72784.patch.ef8ce71aa9f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72784#discussion_r342149806
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mesonpep517/default.nix b/pkgs/development/python-modules/mesonpep517/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  # This should be propagated as long as meson comes with a hook.
> +  # Unless we patch mesonpep517 to a meson path?
> +  dontUseMesonConfigure = true;
> +
> +  meta = {
> +    description = "Create pep517 compliant packages from the meson build system";
> +    homepage = https://gitlab.com/thiblahute/mesonpep517;
> +    license = lib.licenses.asl;

incorrect license
