From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tellico: init at 3.3.0
Date: Wed, 17 Jun 2020 17:15:05 +0000
Message-ID: <86128.rc441701939@nixpkgs.nixlore.dev>
In-Reply-To: <86128.rc441701023@nixpkgs.nixlore.dev>
References: <86128@nixpkgs.nixlore.dev> <86128.rc441701023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86128#discussion_r441701939
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tellico/default.nix b/pkgs/applications/misc/tellico/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +, makeWrapper
> +, kdoctools
> +}:
> +
> +mkDerivation rec {
> +  name = "tellico";
> +  version = "3.3.0";
> +  pversion = "3.3";

oh even better, there is `lib.versions.majorMinor`
