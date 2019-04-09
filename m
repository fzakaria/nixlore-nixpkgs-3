From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] demoit: init at unstable-2019-03-29
Date: Tue, 09 Apr 2019 00:28:28 +0000
Message-ID: <56234.rc273286999@nixpkgs.nixlore.dev>
In-Reply-To: <56234.patch.5e4ca6a0da6e@nixpkgs.nixlore.dev>
References: <56234@nixpkgs.nixlore.dev> <56234.patch.5e4ca6a0da6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56234#discussion_r273286999
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/demoit/default.nix b/pkgs/servers/demoit/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv
> +, buildGoPackage
> +, fetchFromGitHub
> +}:
> +
> +buildGoPackage rec {
> +  name = "demoit-${version}";

Please change to `pname = "demoit";`
