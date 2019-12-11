From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Remove mbedtls_1_3, alienfx, coprthr, firestr
Date: Wed, 11 Dec 2019 09:56:02 +0000
Message-ID: <75310.rc356499943@nixpkgs.nixlore.dev>
In-Reply-To: <75310.rc356388852@nixpkgs.nixlore.dev>
References: <75310@nixpkgs.nixlore.dev> <75310.rc356388852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75310#discussion_r356499943
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -219,6 +222,7 @@ mapAliases ({
>    man_db = man-db; # added 2016-05
>    manpages = man-pages; # added 2015-12-06
>    mariadb-client = hiPrio mariadb.client; #added 2019.07.28
> +  mbedtls_1_3 = throw "End of life, see https://tls.mbed.org/kb/how-to/upgrade-2.0"; # added 2019-12-08

Right. Done in a8df1b12307b41a0bc1bbc1598be8bb882c3a41e
