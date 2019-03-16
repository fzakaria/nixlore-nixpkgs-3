From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jcal: init at 0.4.1
Date: Sat, 16 Mar 2019 17:46:50 +0000
Message-ID: <57760.rc266209416@nixpkgs.nixlore.dev>
In-Reply-To: <57760.patch.c3e17e7d764c@nixpkgs.nixlore.dev>
References: <57760@nixpkgs.nixlore.dev> <57760.patch.c3e17e7d764c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57760#discussion_r266209416
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jcal/default.nix b/pkgs/development/libraries/jcal/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  preConfigure = ''
> +    cd sources/
> +    ./autogen.sh
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Jalali Calendar Library";

Consider using the first paragraph from the readme here, it's more descriptive.
