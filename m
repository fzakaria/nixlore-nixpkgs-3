From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Add ModSecurity Connector
Date: Thu, 24 Aug 2017 22:33:37 +0000
Message-ID: <28544.rc135147605@nixpkgs.nixlore.dev>
In-Reply-To: <28544@nixpkgs.nixlore.dev>
References: <28544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28544#discussion_r135147605
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/libmodsecurity/default.nix b/pkgs/tools/security/libmodsecurity/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    "--with-curl=${curl.dev}"
> +    "--with-libxml=${libxml2.dev}"
> +    "--with-pcre=${pcre.dev}"
> +    "--with-yajl=${yajl}"
> +  ];
> +
> +  meta = {
> +    description = "libModSecurity";

Please provide a proper description.  Also consider indicating which license is used, too.
