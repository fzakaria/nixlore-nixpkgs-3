From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] demoit: init at unstable-2019-03-29
Date: Tue, 26 Feb 2019 19:10:45 +0000
Message-ID: <56234.rc260442055@nixpkgs.nixlore.dev>
In-Reply-To: <56234.rc259580332@nixpkgs.nixlore.dev>
References: <56234@nixpkgs.nixlore.dev> <56234.rc259580332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56234#discussion_r260442055
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/demoit/default.nix b/pkgs/servers/demoit/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv
> +, buildGoPackage
> +, fetchFromGitHub
> +}:
> +
> +buildGoPackage rec {
> +  name = "demoit";

Now it should be ok
