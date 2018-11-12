From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gremlin-console: init at 3.3.3
Date: Mon, 12 Nov 2018 00:21:21 +0000
Message-ID: <47511.rc232512462@nixpkgs.nixlore.dev>
In-Reply-To: <47511.patch.28e08aa254bd@nixpkgs.nixlore.dev>
References: <47511@nixpkgs.nixlore.dev> <47511.patch.28e08aa254bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47511#discussion_r232512462
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gremlin-console/default.nix b/pkgs/applications/misc/gremlin-console/default.nix
> @@ -0,0 +1,29 @@
> +{ pkgs, fetchzip, stdenv, makeWrapper, openjdk }:
> +
> +stdenv.mkDerivation rec {
> +  name = "gremlin-console-${version}";
> +  version = "3.3.3";
> +  src = fetchzip {
> +    url = "http://www-eu.apache.org/dist/tinkerpop/${version}/apache-tinkerpop-gremlin-console-${version}-bin.zip";

Aw poo, they seem to delete older revisions!

 * http://www-eu.apache.org/dist/tinkerpop/

Currently 404s!
