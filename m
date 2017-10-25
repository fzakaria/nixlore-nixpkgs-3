From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shmig: init at 2017-07-24
Date: Wed, 25 Oct 2017 20:06:12 +0000
Message-ID: <30554.rc146971523@nixpkgs.nixlore.dev>
In-Reply-To: <30554.rc146968732@nixpkgs.nixlore.dev>
References: <30554@nixpkgs.nixlore.dev> <30554.rc146968732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30554#discussion_r146971523
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/shmig/default.nix b/pkgs/development/tools/database/shmig/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  '';
> +
> +  preBuild = ''
> +    mkdir -p $out/bin
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Database migration tool written in BASH.

I always use the description from GitHub. However I think that you might be right, I'll fine a better one :-)
