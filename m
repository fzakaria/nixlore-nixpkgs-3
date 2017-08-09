From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check_ssl_cert: init at 1.51.0
Date: Wed, 09 Aug 2017 21:20:39 +0000
Message-ID: <28069.rc132310101@nixpkgs.nixlore.dev>
In-Reply-To: <28069.rc132149962@nixpkgs.nixlore.dev>
References: <28069@nixpkgs.nixlore.dev> <28069.rc132149962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28069#discussion_r132310101
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/nagios/plugins/check_ssl_cert.nix b/pkgs/servers/monitoring/nagios/plugins/check_ssl_cert.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  name = "check_ssl_cert-${version}";
> +  version = "1.51.0";
> +
> +  src = fetchgit {
> +    url = https://github.com/matteocorti/check_ssl_cert;
> +    rev = "4e31a82008a48cd6efb82914e0bb1e136b339a31"; # v1.51.0

awesome, didn't know that! your solution is so much better.
