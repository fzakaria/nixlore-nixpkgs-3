From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Eduvpn client: init at 1.0.1
Date: Sat, 03 Mar 2018 10:31:11 +0000
Message-ID: <36122.rc172013179@nixpkgs.nixlore.dev>
In-Reply-To: <36122.rc171985004@nixpkgs.nixlore.dev>
References: <36122@nixpkgs.nixlore.dev> <36122.rc171985004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36122#discussion_r172013179
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/python-eduvpn-client/default.nix b/pkgs/applications/networking/python-eduvpn-client/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    gdk_pixbuf
> +  ];
> +
> +  # Checks need X environment
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/eduvpn/python-eduvpn-client";

Added the overall homepage of the eduVPN project, as that gives more context.
