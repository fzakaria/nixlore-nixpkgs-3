From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] box86: Migrate to by-name, modernize
Date: Fri, 01 Jan 2027 19:25:23 +0000
Message-ID: <610247.rc5118467703@nixpkgs.nixlore.dev>
In-Reply-To: <610247.patch.69d1dac8c6f8@nixpkgs.nixlore.dev>
References: <610247@nixpkgs.nixlore.dev> <610247.patch.69d1dac8c6f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610247#discussion_r5118467703
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101192523.GXWvkqCqWSYFymxgHUZaH7qfz-VjTtt13zyWiVMPY3E@z>

> diff --git a/pkgs/by-name/bo/box86/package.nix b/pkgs/by-name/bo/box86/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +    meta = {
> +      homepage = "https://box86.org/";
> +      description = "Lets you run x86 Linux programs on non-x86 Linux systems";
> +      changelog = "https://github.com/ptitSeb/box86/releases/tag/v${finalAttrs.version}";
> +      license = lib.licenses.mit;
> +      maintainers = with lib.maintainers; [
> +        gador
> +        guelakais

Don't do this without first asking the other maintainers. And please don't lump it together with this kind of migration, as it completely obscures the addition…
