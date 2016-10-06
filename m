From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgpdump: init at v0.31
Date: Thu, 06 Oct 2016 01:35:40 +0000
Message-ID: <19257.rc82104151@nixpkgs.nixlore.dev>
In-Reply-To: <19257.rc82101014@nixpkgs.nixlore.dev>
References: <19257@nixpkgs.nixlore.dev> <19257.rc82101014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19257#discussion_r82104151
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pgpdump/default.nix b/pkgs/tools/security/pgpdump/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    owner = "kazu-yamamoto";
> +    repo = "pgpdump";
> +    rev = "v${version}";
> +    sha256 = "05ywdgxzq3976dsy95vgdx3nnhd9i9vypzyrkabpmnxphfnjfrb4";
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = "A PGP packet visualizer.";

Whoops, I actually added the dot after reading trough CONTRIBUTING.md - I sometimes tend to miss negations...
