From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnupg-pkcs11-scd: init at 0.9.2
Date: Wed, 30 Oct 2019 13:28:18 +0000
Message-ID: <71266.rc340611494@nixpkgs.nixlore.dev>
In-Reply-To: <71266.patch.10d7313c0136@nixpkgs.nixlore.dev>
References: <71266@nixpkgs.nixlore.dev> <71266.patch.10d7313c0136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71266#discussion_r340611494
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gnupg-pkcs11-scd/default.nix b/pkgs/tools/security/gnupg-pkcs11-scd/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    description = "A smart-card daemon to enable the use of PKCS#11 tokens with GnuPG";
> +    longDescription = ''
> +    gnupg-pkcs11 is a project to implement a BSD-licensed smart-card
> +    daemon to enable the use of PKCS#11 tokens with GnuPG.
> +    '';
> +    homepage = http://gnupg-pkcs11.sourceforge.net/;
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ lschuermann philandstuff ];

Looks good!
