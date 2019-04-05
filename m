From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gettext: apply patch for CVE 2018-18751
Date: Fri, 05 Apr 2019 08:49:17 +0000
Message-ID: <58997.rc272496664@nixpkgs.nixlore.dev>
In-Reply-To: <58997.patch.3d9e28e96dac@nixpkgs.nixlore.dev>
References: <58997@nixpkgs.nixlore.dev> <58997.patch.3d9e28e96dac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58997#discussion_r272496664
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/automake/automake-1.15.x.nix b/pkgs/development/tools/misc/automake/automake-1.15.x.nix
> @@ -0,0 +1,49 @@
> [...]
> +      `Makefile.in' files compliant with the GNU Coding
> +      Standards.  Automake requires the use of Autoconf.
> +    '';
> +
> +    platforms = stdenv.lib.platforms.all;
> +  };
> +}
> +

Please remove the empty lines at the end.
