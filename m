From: "bqv" <bqv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] guix: init at 1.1.0
Date: Fri, 03 Apr 2020 14:08:49 +0000
Message-ID: <84004.rc403031925@nixpkgs.nixlore.dev>
In-Reply-To: <84004.rc402647400@nixpkgs.nixlore.dev>
References: <84004@nixpkgs.nixlore.dev> <84004.rc402647400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84004#discussion_r403031925
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-ssh/default.nix b/pkgs/development/guile-modules/guile-ssh/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +, autoreconfHook, pkg-config, texinfo, which
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "guile-ssh";
> +  version = "0.12.0";
> +
> +  src = fetchurl {

Same as ever
