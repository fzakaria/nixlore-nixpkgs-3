From: "bqv" <bqv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] guix: init at 1.1.0
Date: Fri, 03 Apr 2020 14:09:12 +0000
Message-ID: <84004.rc403032176@nixpkgs.nixlore.dev>
In-Reply-To: <84004.rc402647221@nixpkgs.nixlore.dev>
References: <84004@nixpkgs.nixlore.dev> <84004.rc402647221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84004#discussion_r403032176
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-sqlite3/default.nix b/pkgs/development/guile-modules/guile-sqlite3/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +, autoreconfHook, pkg-config, texinfo
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "guile-sqlite3";
> +  version = "0.1.0";
> +
> +  src = fetchurl {

Ditto what I said on guile-json
