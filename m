From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gebaar-libinput: init at 0.0.5
Date: Sun, 15 Dec 2019 09:33:00 +0000
Message-ID: <74896.rc357965638@nixpkgs.nixlore.dev>
In-Reply-To: <74896.rc357965367@nixpkgs.nixlore.dev>
References: <74896@nixpkgs.nixlore.dev> <74896.rc357965367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74896#discussion_r357965638
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/gebaar-libinput/default.nix b/pkgs/tools/inputmethods/gebaar-libinput/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    fetchSubmodules = true;
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig cmake ];
> +  buildInputs = [ libinput zlib ];
> +
> +  meta = with lib; {
> +    description =

It is one line, just with a line break between = and "; Again, nixfmt does this I just leave it alone.
