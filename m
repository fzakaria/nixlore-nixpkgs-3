From: "nathyong" <nathyong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] helix-cli: init at 2018.1.1705517
Date: Mon, 01 Jul 2019 01:37:34 +0000
Message-ID: <48091.rc298860793@nixpkgs.nixlore.dev>
In-Reply-To: <48091.rc237353245@nixpkgs.nixlore.dev>
References: <48091@nixpkgs.nixlore.dev> <48091.rc237353245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48091#discussion_r298860793
X-GitHub-Login: nathyong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/helix-cli/default.nix b/pkgs/applications/version-management/helix-cli/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +      $out/bin/p4
> +    '';
> +
> +  libPath = stdenv.lib.makeLibraryPath
> +    [ stdenv.cc.libc ];
> +
> +  meta = {
> +    description = "Helix Command-Line Client (p4)";

Addressed in 56faea6e27390354b5d6d650e1ab7780444f67f2, thanks.
