From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shmig: init at 2017-07-24
Date: Wed, 25 Oct 2017 19:54:43 +0000
Message-ID: <30554.rc146968732@nixpkgs.nixlore.dev>
In-Reply-To: <30554.patch.02b15a418a86@nixpkgs.nixlore.dev>
References: <30554@nixpkgs.nixlore.dev> <30554.patch.02b15a418a86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30554#discussion_r146968732
X-GitHub-Login: joachifm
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

Just a nit but is the implementation language really important information?
