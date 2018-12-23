From: "liclac" <liclac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cardpeek: init at 0.8.4
Date: Sun, 23 Dec 2018 00:04:28 +0000
Message-ID: <52653.rc243749398@nixpkgs.nixlore.dev>
In-Reply-To: <52653.rc243736934@nixpkgs.nixlore.dev>
References: <52653@nixpkgs.nixlore.dev> <52653.rc243736934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52653#discussion_r243749398
X-GitHub-Login: liclac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cardpeek/default.nix b/pkgs/applications/misc/cardpeek/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    buildInputs = [ glib gtk3 pcsclite lua5_2 curl readline ];
> +
> +    enableParallelBuilding = true;
> +
> +    meta = with stdenv.lib; {
> +      homepage = https://github.com/L1L1/cardpeek;
> +      description = "A tool to read the contents of ISO7816 smart cards";
> +      license = licenses.gpl3;

Ah, thank you!
