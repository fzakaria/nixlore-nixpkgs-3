From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bamf: 0.5.3 -> 2018-02-07, fix build
Date: Tue, 30 Oct 2018 17:05:59 +0000
Message-ID: <49468.rc229399797@nixpkgs.nixlore.dev>
In-Reply-To: <49468.rc229390348@nixpkgs.nixlore.dev>
References: <49468@nixpkgs.nixlore.dev> <49468.rc229390348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49468#discussion_r229399797
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/bamf/default.nix b/pkgs/development/libraries/bamf/default.nix
> @@ -1,54 +1,66 @@
> [...]
> +    gtk-doc
> +    libtool
> +    pkgconfig
>      vala
> +    which
>      # Tests
> -    xorgserver
> +    python2

Hmm, we only fixed libxml2 :-/ https://github.com/NixOS/nixpkgs/pull/48609
