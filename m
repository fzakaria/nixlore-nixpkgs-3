From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxterminal: init at 0.3.1
Date: Mon, 01 Jan 2018 23:02:02 +0000
Message-ID: <33240.rc159165600@nixpkgs.nixlore.dev>
In-Reply-To: <33240.patch.a5880ace7fbc@nixpkgs.nixlore.dev>
References: <33240@nixpkgs.nixlore.dev> <33240.patch.a5880ace7fbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33240#discussion_r159165600
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/build-single-xml-catalog.sh b/pkgs/build-support/setup-hooks/build-single-xml-catalog.sh
> @@ -0,0 +1,21 @@
> +# Creates a single XML catalog that references the catalogs found by
> +# findXMLCatalogs.
> +# Useful for situations where only one catalog is expected.
> +buildSingleXMLCatalog() {

Probably better if this takes a single argument which is the output file produced.
