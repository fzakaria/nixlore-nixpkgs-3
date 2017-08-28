From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libipfix: init at 110209
Date: Mon, 28 Aug 2017 20:07:37 +0000
Message-ID: <28638.rc135620454@nixpkgs.nixlore.dev>
In-Reply-To: <28638.patch.87bce0423cfc@nixpkgs.nixlore.dev>
References: <28638@nixpkgs.nixlore.dev> <28638.patch.87bce0423cfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28638#discussion_r135620454
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libipfix/default.nix b/pkgs/development/libraries/libipfix/default.nix
> @@ -0,0 +1,16 @@
> [...]
> +    url = " http://sourceforge.net/projects/libipfix/files/libipfix/libipfix_110209.tgz";
> +    sha256 = "0h7v0sxjjdc41hl5vq2x0yhyn04bczl11bqm97825mivrvfymhn6";
> +  };
> +  meta = {
> +    homepage = http://libipfix.sourceforge.net/;
> +    description = "The libipfix C-library implements the IPFIX protocol defined by the IP Flow Information Export working group of the IETF.";
> +    license = stdenv.lib.licenses.lgpl3;
> +    platforms = stdenv.lib.platforms.linux;

Do you want to maintain this package?
