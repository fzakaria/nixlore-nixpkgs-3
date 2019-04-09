From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] demoit: init at unstable-2019-03-29
Date: Tue, 09 Apr 2019 05:43:08 +0000
Message-ID: <56234.rc273332077@nixpkgs.nixlore.dev>
In-Reply-To: <56234.rc273287218@nixpkgs.nixlore.dev>
References: <56234@nixpkgs.nixlore.dev> <56234.rc273287218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56234#discussion_r273332077
X-GitHub-Login: freezeboy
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
> +  version = "20190215";

set version to "unstable-YYYY-DD-MM"
