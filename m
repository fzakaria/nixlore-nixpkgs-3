From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update Bitcoin and its MiniUPnPc dependency
Date: Mon, 30 Jul 2018 04:55:22 +0000
Message-ID: <44214.rc206014844@nixpkgs.nixlore.dev>
In-Reply-To: <44214.patch.75d567e8a508@nixpkgs.nixlore.dev>
References: <44214@nixpkgs.nixlore.dev> <44214.patch.75d567e8a508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44214#discussion_r206014844
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/bitcoin.nix b/pkgs/applications/altcoins/bitcoin.nix
> @@ -5,13 +5,13 @@
> [...]
> +  version = "0.16.2";
>  
>    src = fetchurl {
>      urls = [ "https://bitcoincore.org/bin/bitcoin-core-${version}/bitcoin-${version}.tar.gz"
>               "https://bitcoin.org/bin/bitcoin-core-${version}/bitcoin-${version}.tar.gz"
>             ];
> -    sha256 = "1zkqp93yircd3pbxczxfnibkpq0sgcv5r7wg6d196b9pwgr9zd39";
> +    sha256 = "1n07qykx5hc0ph8fwn7hfrbsrjv19fdzvs5h0nysq4wfgn5wa40r";

Verified this is the hash signed by the bitcoin release key
