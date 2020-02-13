From: "mothsART" <mothsART@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drawing: init at 0.4.10
Date: Thu, 13 Feb 2020 22:59:38 +0000
Message-ID: <79876.rc379166949@nixpkgs.nixlore.dev>
In-Reply-To: <79876.rc378739668@nixpkgs.nixlore.dev>
References: <79876@nixpkgs.nixlore.dev> <79876.rc378739668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79876#discussion_r379166949
X-GitHub-Login: mothsART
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

it seems, yes : https://maoschanz.github.io/drawing/ 

> A simple drawing application for Linux.
