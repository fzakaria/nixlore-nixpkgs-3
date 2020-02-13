From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drawing: init at 0.4.10
Date: Thu, 13 Feb 2020 09:25:04 +0000
Message-ID: <79876.rc378739668@nixpkgs.nixlore.dev>
In-Reply-To: <79876.patch.e3c109223233@nixpkgs.nixlore.dev>
References: <79876@nixpkgs.nixlore.dev> <79876.patch.e3c109223233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79876#discussion_r378739668
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/drawing/default.nix b/pkgs/applications/graphics/drawing/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "drawing";
> +    homepage = "https://github.com/maoschanz/drawing";
> +    maintainers = with maintainers; [ mothsart ];
> +    license = licenses.gpl3;
> +    platforms = platforms.linux;

Does this actually only work on linux?
