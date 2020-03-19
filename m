From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] page: init at 2.3.4
Date: Thu, 19 Mar 2020 18:00:02 +0000
Message-ID: <82949.rc395218554@nixpkgs.nixlore.dev>
In-Reply-To: <82949.patch.f9b239e25acd@nixpkgs.nixlore.dev>
References: <82949@nixpkgs.nixlore.dev> <82949.patch.f9b239e25acd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82949#discussion_r395218554
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/page/default.nix b/pkgs/tools/misc/page/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  cargoSha256 = "0z1qlz0kpj2vpg3snl51qhmdgs71d2g6bs9mjkb11j545z9b0rrf";
> +
> +  meta = with stdenv.lib; {
> +    description = "Use neovim as pager";
> +    homepage = "https://github.com/I60R/page";
> +    license = stenv.lib.licenses.mit;
> +    platforms = platforms.all;
> +    maintainer = stdenv.lib.maintainers.s1341;

even if you are the only maintainer this should be plural and a list.
