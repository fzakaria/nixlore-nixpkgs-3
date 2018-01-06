From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-httpd: enable brotli support by default
Date: Sat, 06 Jan 2018 17:22:12 +0000
Message-ID: <33481.rc160030524@nixpkgs.nixlore.dev>
In-Reply-To: <33481.patch.a84a149651ed@nixpkgs.nixlore.dev>
References: <33481@nixpkgs.nixlore.dev> <33481.patch.a84a149651ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33481#discussion_r160030524
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/apache-httpd/2.4.nix b/pkgs/servers/http/apache-httpd/2.4.nix
> @@ -4,13 +4,15 @@
>  , http2Support ? true, nghttp2
>  , ldapSupport ? true, openldap
>  , libxml2Support ? true, libxml2
> +, brotliSupport ? true, brotli ? null

what is the purpose of the `null` default?
