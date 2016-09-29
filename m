From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enpass: init at 5.3.0
Date: Thu, 29 Sep 2016 20:24:46 +0000
Message-ID: <18868.rc81226273@nixpkgs.nixlore.dev>
In-Reply-To: <18868.rc80380111@nixpkgs.nixlore.dev>
References: <18868@nixpkgs.nixlore.dev> <18868.rc80380111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18868#discussion_r81226273
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/enpass/default.nix b/pkgs/tools/security/enpass/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +      description = "a well known password manager";
> +      homepage = https://www.enpass.io/;
> +      license = stdenv.lib.licenses.unfree;
> +      platforms = stdenv.lib.platforms.linux;
> +    };
> +
> +    buildInputs = [makeWrapper dpkg patchelf ];
> +    phases = [ "unpackPhase" "installPhase" ];

i missed the correct way to do that, what documentation might help?
