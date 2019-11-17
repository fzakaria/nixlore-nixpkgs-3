From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rasm: init at 0.117
Date: Sun, 17 Nov 2019 09:54:40 +0000
Message-ID: <73518.rc347127239@nixpkgs.nixlore.dev>
In-Reply-To: <73518.rc347125405@nixpkgs.nixlore.dev>
References: <73518@nixpkgs.nixlore.dev> <73518.rc347125405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73518#discussion_r347127239
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rasm/default.nix b/pkgs/development/compilers/rasm/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "rasm";
> +  version = "0.116";
> +  name = "${pname}-${version}";
> +
> +  src = fetchurl {
> +    name = "rasm_v0116_src.zip";
> +    url = "http://www.cpcwiki.eu/forum/programming/rasm-z80-assembler-in-beta/?action=dlattach;attach=30015";

it's the official url according http://www.roudoudou.com/rasm/ . If i've time i would contact author but you know, most of time, such people doesn't work with git and has no opensource culture. BTW I'll try later since it's a compatriot.
