From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyjade: move to own file and fix homepage
Date: Sat, 10 Mar 2018 10:56:45 +0000
Message-ID: <36731.rc173619110@nixpkgs.nixlore.dev>
In-Reply-To: <36731.patch.77330e18f4b1@nixpkgs.nixlore.dev>
References: <36731@nixpkgs.nixlore.dev> <36731.patch.77330e18f4b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36731#discussion_r173619110
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyjade/default.nix b/pkgs/development/python-modules/pyjade/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  # No tests distributed. https://github.com/syrusakbary/pyjade/issues/262
> +  doCheck = false;
> +  meta = with stdenv.lib; {
> +    description = "Jade syntax template adapter for Django, Jinja2, Mako and Tornado templates";
> +    homepage    = "https://github.com/syrusakbary/pyjade";
> +    license     = licenses.mit;
> +    maintainers = with maintainers; [ nand0p ];
> +    platforms   = platforms.all;

this should not be set
