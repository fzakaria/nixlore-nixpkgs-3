From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gettext: apply patch for CVE 2018-18751
Date: Fri, 05 Apr 2019 09:17:54 +0000
Message-ID: <58997.rc272506581@nixpkgs.nixlore.dev>
In-Reply-To: <58997.rc272496664@nixpkgs.nixlore.dev>
References: <58997@nixpkgs.nixlore.dev> <58997.rc272496664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58997#discussion_r272506581
X-GitHub-Login: ctheune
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

Hmm. Is that policy? Didn't know about that - rather I have my setup to explicitly ensure a single newline at the end of the file. Old Unix tradition and such, right?
