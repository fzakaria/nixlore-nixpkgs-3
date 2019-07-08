From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drawio: init at 10.8.0
Date: Mon, 08 Jul 2019 13:45:05 +0000
Message-ID: <64109.rc301100846@nixpkgs.nixlore.dev>
In-Reply-To: <64109.rc301076623@nixpkgs.nixlore.dev>
References: <64109@nixpkgs.nixlore.dev> <64109.rc301076623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64109#discussion_r301100846
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/drawio/default.nix b/pkgs/applications/graphics/drawio/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +    # Update binary path
> +    substituteInPlace $out/share/applications/draw.io.desktop \
> +      --replace /opt/draw.io/draw.io $out/bin/draw.io
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A desktop application for creating diagrams";
> +    homepage    = https://about.draw.io/;

Fixed.
