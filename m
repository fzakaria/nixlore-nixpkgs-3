From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stubby: init at 0.2.2
Date: Fri, 02 Mar 2018 16:19:44 +0000
Message-ID: <36225.rc171891818@nixpkgs.nixlore.dev>
In-Reply-To: <36225.patch.61dc6030bf31@nixpkgs.nixlore.dev>
References: <36225@nixpkgs.nixlore.dev> <36225.patch.61dc6030bf31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36225#discussion_r171891818
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/stubby/default.nix b/pkgs/tools/networking/stubby/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  nativeBuildInputs = [ libtool m4 libbsd libyaml autoreconfHook ];
> +
> +  buildInputs = [ doxygen getdns automake file check ];
> +
> +  meta = with stdenv.lib; {
> +    description = "A local DNS Privacy stub resolver (using DNS-over-TLS)";
> +    longDescription = ''
> +Stubby is an application that acts as a local DNS Privacy stub

nit: Indentation (start two spaces past the `l` of `longDescription`
