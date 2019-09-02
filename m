From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pastel: init at 0.5.3
Date: Mon, 02 Sep 2019 22:23:29 +0000
Message-ID: <67960.rc320051390@nixpkgs.nixlore.dev>
In-Reply-To: <67960.r282710505@nixpkgs.nixlore.dev>
References: <67960@nixpkgs.nixlore.dev> <67960.r282710505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67960#discussion_r320051390
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pastel-rs/default.nix b/pkgs/tools/misc/pastel-rs/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  cargoSha256 = "05yvlm7z3zfn8qd8nb9zpch9xsfzidrpyrgg2vij3h3q095mdm66";
> +
> +  meta = with stdenv.lib; {
> +    description = "A rust command-line tool to generate, analyze, convert and manipulate colors";
> +    homepage = "https://github.com/sharkdp/pastel";
> +    license = with licenses; [ mit apache ];
> +    maintainers = [ maintainers.mtrsk ];

Thanks for making yourself a maintainer! This currently isn't building though because mtrsk is currently not a maintainer on the master branch. Could you add yourself to `maintainers/maintainer-list.nix`?
