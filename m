From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gen-oath-safe: init at 2017-01-23
Date: Sat, 01 Jul 2017 12:33:13 +0000
Message-ID: <27002.rc125161596@nixpkgs.nixlore.dev>
In-Reply-To: <27002.patch.f075c0c9fa76@nixpkgs.nixlore.dev>
References: <27002@nixpkgs.nixlore.dev> <27002.patch.f075c0c9fa76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27002#discussion_r125161596
X-GitHub-Login: FRidh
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

are you going to maintain this package?
