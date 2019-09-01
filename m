From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tclreadline: init at 2.3.8
Date: Sun, 01 Sep 2019 15:04:00 +0000
Message-ID: <66830.rc319763758@nixpkgs.nixlore.dev>
In-Reply-To: <66830.rc319721164@nixpkgs.nixlore.dev>
References: <66830@nixpkgs.nixlore.dev> <66830.rc319721164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66830#discussion_r319763758
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/tclreadline/default.nix b/pkgs/development/interpreters/tclreadline/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +  buildInputs = [
> +    readline
> +    tcl
> +    tk
> +  ];
> +
> +  # Substitute hardcoded /usr/bin/... links with store links
> +  postPatch = ''

Yes, with the right arguments it does! Thanks for your help @jtojnar, I'm not really familiar with autoconf.

Force-pushed.
