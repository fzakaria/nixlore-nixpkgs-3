From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sslsplit: init at 0.5.5
Date: Sun, 30 Jun 2019 10:55:21 +0000
Message-ID: <63922.rc298828184@nixpkgs.nixlore.dev>
In-Reply-To: <63922.rc298811351@nixpkgs.nixlore.dev>
References: <63922@nixpkgs.nixlore.dev> <63922.rc298811351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63922#discussion_r298828184
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/sslsplit/default.nix b/pkgs/tools/networking/sslsplit/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    "PREFIX="
> +    "OPENSSL_BASE=${openssl.dev}"
> +    "LIBEVENT_BASE=${libevent.dev}"
> +    "LIBPCAP_BASE=${libpcap}"
> +    "LIBNET_BASE=${libnet}"
> +  ];
> +
> +  meta = with stdenv.lib; {

Great! Please be sure to add yourself to the maintainer list in a separate commit.
