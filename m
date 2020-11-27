From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uniutils: init @ 2.27
Date: Fri, 27 Nov 2020 13:34:39 +0000
Message-ID: <85540.rc531605404@nixpkgs.nixlore.dev>
In-Reply-To: <85540.patch.c014c8ea654c@nixpkgs.nixlore.dev>
References: <85540@nixpkgs.nixlore.dev> <85540.patch.c014c8ea654c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85540#discussion_r531605404
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/ascii2binary/default.nix b/pkgs/tools/text/ascii2binary/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +    url = "mirror://debian/pool/main/a/${pname}/${pname}_${version}.orig.tar.gz";
> +    sha256 = "1a9md30a60mrr6jri172m88ni5ygj1i8ghdzfgjksl6w5cmk7p5d";
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = "Convert between ASCII, hexadecimal and binary representations";
> +    homepage = "https://www.billposer.org/software.html";
> +    maintainers = with maintainers; [ synthetica ];

Please add license and platforms.
