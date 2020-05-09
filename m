From: "bqv" <bqv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] guix: init at 1.1.0
Date: Sat, 09 May 2020 06:38:57 +0000
Message-ID: <85463.rc422459904@nixpkgs.nixlore.dev>
In-Reply-To: <85463.rc421680396@nixpkgs.nixlore.dev>
References: <85463@nixpkgs.nixlore.dev> <85463.rc421680396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85463#discussion_r422459904
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-gcrypt/default.nix b/pkgs/development/guile-modules/guile-gcrypt/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  buildInputs = [ guile ];
> +  propagatedBuildInputs = [ libgcrypt ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Bindings to Libgcrypt for GNU Guile";
> +    homepage = "https://notabug.org/cwebber/guile-gcrypt";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ bqv ];

It is actually the first one - presumably you're looking at commit dates or something similar which will be very very wrong by now due to my "creative" rebases
