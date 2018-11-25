From: "kliu128" <kliu128@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] LizardFS: 3.11.3 -> 3.12.0, add Berkeley DB support
Date: Sun, 25 Nov 2018 00:44:12 +0000
Message-ID: <50904.rc236057414@nixpkgs.nixlore.dev>
In-Reply-To: <50904.rc235733661@nixpkgs.nixlore.dev>
References: <50904@nixpkgs.nixlore.dev> <50904.rc235733661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50904#discussion_r236057414
X-GitHub-Login: kliu128
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/lizardfs/default.nix b/pkgs/tools/filesystems/lizardfs/default.nix
> @@ -16,28 +18,44 @@
> [...]
> +    sha256 = "0zk73wmx82ari3m2mv0zx04x1ggsdmwcwn7k6bkl5c0jnxffc4ax";
>    };
>  
> -  buildInputs = 
> -    [ cmake fuse asciidoc libxml2 libxslt docbook_xml_dtd_412 docbook_xsl
> +  buildInputs =
> +    [ cmake db fuse asciidoc libxml2 libxslt docbook_xml_dtd_412 docbook_xsl
>        zlib boost pkgconfig judy pam makeWrapper

Fixed!
