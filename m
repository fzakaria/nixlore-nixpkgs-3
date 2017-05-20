From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Passopolis password manager service
Date: Sat, 20 May 2017 14:12:12 +0000
Message-ID: <25907.rc117610320@nixpkgs.nixlore.dev>
In-Reply-To: <25907.rc117603322@nixpkgs.nixlore.dev>
References: <25907@nixpkgs.nixlore.dev> <25907.rc117603322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25907#discussion_r117610320
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/passopolis/default.nix b/pkgs/servers/passopolis/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  buildInputs = [ git python ];
> +  antTargets = [ "jar" ];
> +
> +  meta = {
> +    homepage = "https://github.com/WeAreWizards/passopolis-server";
> +    description = "A well-designed, well-functioning and secure secret manager.";
> +    license = stdenv.lib.licenses.gpl3;

I can squash that too when merging. Can you add yourself as maintainer then? https://github.com/nixos-users/wiki/wiki/Get-Involved#becoming-a-nixpkgs-maintainer
