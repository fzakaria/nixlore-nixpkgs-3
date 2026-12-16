From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zasper: init at 2.3.1
Date: Wed, 16 Dec 2026 16:27:35 +0000
Message-ID: <598685.rc4949348955@nixpkgs.nixlore.dev>
In-Reply-To: <598685.rc4948030551@nixpkgs.nixlore.dev>
References: <598685@nixpkgs.nixlore.dev> <598685.rc4948030551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598685#discussion_r4949348955
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216162735.c8__J3IRg9P2Xd5UfqngwLtQNR2eMWDu4KVISrRuEZM@z>

> diff --git a/pkgs/by-name/za/zasper/package.nix b/pkgs/by-name/za/zasper/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  nix-update-script,
> +}:
> +
> +buildGoModule (finalAttrs: {
> +  pname = "zasper";
> +  version = "2.3.1";
> +
> +  __structuredAttrs = true;

The GoModule - your main package - is still missing the requested change. Therefore, it can't be resolved at this point.
