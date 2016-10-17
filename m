From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add dante package & accompanying service module
Date: Mon, 17 Oct 2016 11:00:36 +0000
Message-ID: <19588.rc83620551@nixpkgs.nixlore.dev>
In-Reply-To: <19588.patch.efec7d9787f2@nixpkgs.nixlore.dev>
References: <19588@nixpkgs.nixlore.dev> <19588.patch.efec7d9787f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19588#discussion_r83620551
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dante/default.nix b/pkgs/servers/dante/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  buildInputs = [ pam tcp_wrappers gss libkrb5 cyrus_sasl miniupnpc ];
> +
> +  configureFlags = [
> +    "--with-libc=libc.so.6"
> +  ];
> +
> +  meta = {

how about license and platforms?
