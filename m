From: "valebes" <valebes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rsClock: init at 0.1.0
Date: Mon, 26 Aug 2019 08:35:42 +0000
Message-ID: <67467.rc317504898@nixpkgs.nixlore.dev>
In-Reply-To: <67467.rc317495636@nixpkgs.nixlore.dev>
References: <67467@nixpkgs.nixlore.dev> <67467.rc317495636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67467#discussion_r317504898
X-GitHub-Login: valebes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rsclock/default.nix b/pkgs/applications/misc/rsclock/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  cargoSha256 = "1m0lm8xh1qp0cbx870xy2m0bv047mb00vcwzq7r5gxqx8n61qm4n";
> +
> +  meta = with stdenv.lib; {
> +    description = "A simple terminal clock written in Rust";
> +    homepage = https://github.com/valebes/rsClock;
> +    license = stdenv.lib.licenses.mit;
> +    maintainers = with maintainers; [valebes];
> +    platforms = with platforms; linux ++ freebsd ++ openbsd ++ darwin;

Ok
