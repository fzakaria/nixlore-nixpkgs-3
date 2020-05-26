From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bppsuite: init at 2.4.1
Date: Tue, 26 May 2020 01:13:39 +0000
Message-ID: <82180.rc430111657@nixpkgs.nixlore.dev>
In-Reply-To: <82180.rc430109890@nixpkgs.nixlore.dev>
References: <82180@nixpkgs.nixlore.dev> <82180.rc430109890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82180#discussion_r430111657
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/biology/bpp-core/default.nix b/pkgs/development/libraries/science/biology/bpp-core/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  # of form /nix/store/.../nix/store/.../include,
> +  # probably due to relative vs absolute path issue
> +
> +  doCheck = !stdenv.isDarwin;
> +
> +  meta = with stdenv.lib; {
> +    homepage    = "http://biopp.univ-montp2.fr/wiki/index.php/Main_Page";
> +    description = "C++ bioinformatics libraries and tools";

Done.
