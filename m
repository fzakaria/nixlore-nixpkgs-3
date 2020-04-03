From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tests: add check mariadb galera cluster
Date: Fri, 03 Apr 2020 15:02:30 +0000
Message-ID: <84136.rc403069409@nixpkgs.nixlore.dev>
In-Reply-To: <84136@nixpkgs.nixlore.dev>
References: <84136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84136#discussion_r403069409
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/mysql/mariadb-galera.nix b/nixos/tests/mysql/mariadb-galera.nix
> @@ -0,0 +1,290 @@
> [...]
> +
> +in {
> +  name = "mariadb-galera";
> +  meta = with pkgs.stdenv.lib.maintainers; {
> +    maintainers = [ izorkin ];
> +  };
> +
> +  nodes = {

I'm not really that familiar with Galera. Anyone around that can take a look at this?
