From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gen-oath-safe: init at 2017-01-23
Date: Sat, 01 Jul 2017 16:00:34 +0000
Message-ID: <27002.rc125164383@nixpkgs.nixlore.dev>
In-Reply-To: <27002.rc125161596@nixpkgs.nixlore.dev>
References: <27002@nixpkgs.nixlore.dev> <27002.rc125161596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27002#discussion_r125164383
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gen-oath-safe/default.nix b/pkgs/tools/security/gen-oath-safe/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +        --prefix PATH : ${path}
> +    '';
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/mcepl/gen-oath-safe;
> +    description = "Script for generating HOTP/TOTP keys (and QR code)";
> +    platforms =  platforms.unix;
> +    license = licenses.mit;
> +  };

yep, just forgot to add myself to the list of maintainers :)
