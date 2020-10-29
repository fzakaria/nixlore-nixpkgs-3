From: "griff" <griff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/dovecot: More sieve options and precompiling of scripts
Date: Thu, 29 Oct 2020 22:23:27 +0000
Message-ID: <35536.rc514601846@nixpkgs.nixlore.dev>
In-Reply-To: <35536.rc511565427@nixpkgs.nixlore.dev>
References: <35536@nixpkgs.nixlore.dev> <35536.rc511565427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35536#discussion_r514601846
X-GitHub-Login: griff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/dovecot/plugins/pigeonhole/default.nix b/pkgs/servers/mail/dovecot/plugins/pigeonhole/default.nix
> @@ -11,6 +11,15 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [ dovecot openssl ];
>  
> +  patches = [
> +    # Fix mtime comparison so that scripts can be precompiled

done!
