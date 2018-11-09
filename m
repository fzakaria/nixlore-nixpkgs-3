From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yacreader: init at 9.5.0, libunarr: init at 1.0.1
Date: Fri, 09 Nov 2018 12:18:16 +0000
Message-ID: <49737.rc232234283@nixpkgs.nixlore.dev>
In-Reply-To: <49737.patch.d52de90dba64@nixpkgs.nixlore.dev>
References: <49737@nixpkgs.nixlore.dev> <49737.patch.d52de90dba64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49737#discussion_r232234283
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libunarr/default.nix b/pkgs/development/libraries/libunarr/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +    sha256 = "1db500k6w90qn6qb4j3zcczailmmv81q9lv4bwq516hbncg5p4sl";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/selmf/unarr;
> +    description = "A lightweight decompression library with support for rar, tar and zip archives.";

Same thing
