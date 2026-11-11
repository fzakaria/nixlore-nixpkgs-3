From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bindery: init at 1.56.0
Date: Wed, 11 Nov 2026 05:53:33 +0000
Message-ID: <581268.rc4534495799@nixpkgs.nixlore.dev>
In-Reply-To: <581268.patch.a4d6cfa7532f@nixpkgs.nixlore.dev>
References: <581268@nixpkgs.nixlore.dev> <581268.patch.a4d6cfa7532f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581268#discussion_r4534495799
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261111055333.KEFx4XEPpUnaaL40S-WFLRcjkW2zDnmTzXPUJxUQQDg@z>

> diff --git a/pkgs/by-name/bi/bindery/package.nix b/pkgs/by-name/bi/bindery/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +  buildNpmPackage,
> +  fetchFromGitHub,
> +  makeWrapper,
> +  nix-update-script,
> +}:
> +
> +let
> +  pname = "bindery";

Not reused anywhere. Can go to the main derivation as an attr directly.
