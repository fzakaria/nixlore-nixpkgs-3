From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gsignond: init at 1.0.7
Date: Mon, 15 Oct 2018 00:31:22 +0000
Message-ID: <43133.rc225016760@nixpkgs.nixlore.dev>
In-Reply-To: <43133.patch.923e2af1d497@nixpkgs.nixlore.dev>
References: <43133@nixpkgs.nixlore.dev> <43133.patch.923e2af1d497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43133#discussion_r225016760
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libsignon-glib/default.nix b/pkgs/development/libraries/libsignon-glib/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +
> +  patches = [
> +    # Fixes build with meson 0.48.0 - See related issue -> https://gitlab.com/accounts-sso/gsignond/issues/18
> +    # (fetchpatch {
> +    #   url = "https://gitlab.com/worldofpeace/libsignon-glib/commit/2051cdd78d2a6936f4c1f49ead1f87d764d32a26.patch";
> +    #   sha256 = "0rwfd39i0j8s4ng3ix2h6pci2znq1gxxis0js3rpcx3n9ckv3089";
> +    # })
> +    # Add option to specify path to pygobject override directory

Could you add a link to upstream MR?
