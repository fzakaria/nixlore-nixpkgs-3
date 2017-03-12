From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmm: 4.3 -> 5.1
Date: Sun, 12 Mar 2017 23:19:49 +0000
Message-ID: <23821.rc105572229@nixpkgs.nixlore.dev>
In-Reply-To: <23821.patch.86a23bcffff9@nixpkgs.nixlore.dev>
References: <23821@nixpkgs.nixlore.dev> <23821.patch.86a23bcffff9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23821#discussion_r105572229
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gmm/default.nix b/pkgs/development/libraries/gmm/default.nix
> @@ -1,17 +1,18 @@
> [...]
> -    url = http://download.gna.org/getfem/stable/gmm-4.3.tar.gz;
> -    sha256 = "0wpp3k73wd3rblsrwxl6djq6m11fx3q5wgw0pl41m9liswsw6din";
> +    url ="http://download.gna.org/getfem/stable/${name}.tar.gz";
> +    sha256 = "0di68vdn34kznf96rnwrpb3bbm3ahaczwxd306s9dx41kcqbzrlh";
>    };
>  
> -  meta = { 
> +  meta = with stdenv.lib; {

There is a spurious whitespace at the end of that line.
