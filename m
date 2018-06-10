From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] udisks 2.1.6 -> 2.7.6
Date: Sun, 10 Jun 2018 23:17:33 +0000
Message-ID: <41723.rc194273703@nixpkgs.nixlore.dev>
In-Reply-To: <41723.rc194251168@nixpkgs.nixlore.dev>
References: <41723@nixpkgs.nixlore.dev> <41723.rc194251168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41723#discussion_r194273703
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libblockdev/default.nix b/pkgs/development/libraries/libblockdev/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  outputBin = "dev";
> +
> +  postPatch = ''
> +    patchShebangs scripts
> +  '';
> +
> +  nativeBuildInputs = [
> +    autoreconfHook pkgconfig gtk-doc libxslt docbook_xsl python3 gobjectIntrospection

done.
