From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-upfetch: init at 0.1.0
Date: Sun, 24 Feb 2019 20:51:53 +0000
Message-ID: <56311.rc259639568@nixpkgs.nixlore.dev>
In-Reply-To: <56311.rc259637233@nixpkgs.nixlore.dev>
References: <56311@nixpkgs.nixlore.dev> <56311.rc259637233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56311#discussion_r259639568
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-upfetch/default.nix b/pkgs/tools/package-management/nix-upfetch/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    makeWrapper
> +    asciidoc docbook_xml_dtd_45 docbook_xsl libxml2 libxslt
> +  ];
> +
> +  configurePhase = ''
> +    . configure.sh

It probably will, simply did not know about it, thanks for the suggestion!
