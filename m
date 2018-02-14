From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graph-easy: init at 0.76
Date: Wed, 14 Feb 2018 15:31:34 +0000
Message-ID: <34903.rc168210217@nixpkgs.nixlore.dev>
In-Reply-To: <34903.rc168030535@nixpkgs.nixlore.dev>
References: <34903@nixpkgs.nixlore.dev> <34903.rc168030535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34903#discussion_r168210217
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/graph-easy/default.nix b/pkgs/tools/misc/graph-easy/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +  src = fetchurl {
> +    url = "mirror://cpan/authors/id/S/SH/SHLOMIF/${name}.tar.gz";
> +    sha256 = "d4a2c10aebef663b598ea37f3aa3e3b752acf1fbbb961232c3dbe1155008d1fa";
> +  };
> +  
> +  meta = with stdenv.lib; {
> +    homepage = http://search.cpan.org/~tels/Graph-Easy/bin/graph-easy;
> +    description = "render/convert graphs in/from various formats";

If you think it's appropriate to move it, sure; I think you're better suited to judge that than I am in any case.
