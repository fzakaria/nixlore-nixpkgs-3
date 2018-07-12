From: "fragamus" <fragamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libcsptr: init at 2.0.4
Date: Thu, 12 Jul 2018 12:31:18 +0000
Message-ID: <43385.rc202016335@nixpkgs.nixlore.dev>
In-Reply-To: <43385.rc202000752@nixpkgs.nixlore.dev>
References: <43385@nixpkgs.nixlore.dev> <43385.rc202000752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43385#discussion_r202016335
X-GitHub-Login: fragamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcsptr/default.nix b/pkgs/development/libraries/libcsptr/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "0i1498h2i6zq3fn3zf3iw7glv6brn597165hnibgwccqa8sh3ich";
> +  };
> +
> +  nativeBuildInputs = [ cmake git ];
> +
> +  meta = with stdenv.lib; {
> +    description = "This project is an attempt to bring smart pointer constructs to the (GNU) C programming language.";

done
