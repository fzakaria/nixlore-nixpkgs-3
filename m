From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-slim: init at 1.26.1
Date: Fri, 13 Dec 2019 00:16:27 +0000
Message-ID: <75564.rc357434033@nixpkgs.nixlore.dev>
In-Reply-To: <75564.patch.e2ea94f9200e@nixpkgs.nixlore.dev>
References: <75564@nixpkgs.nixlore.dev> <75564.patch.e2ea94f9200e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75564#discussion_r357434033
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/docker-slim/default.nix b/pkgs/tools/misc/docker-slim/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  modSha256 = "05sayqbr65x98bx61ma6xnkvcsbr9g1lsviazc4szzqdizfck8yr";
> +
> +  meta = with stdenv.lib; {
> +    description = "Minify and secure Docker containers";
> +    homepage = "https://github.com/docker-slim/docker-slim";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ filalex77 ];
> +    platforms = docker.meta.platforms;

just curious, does it depend on docker?
