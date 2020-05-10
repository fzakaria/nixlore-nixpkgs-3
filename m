From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudd: init at 3.0.0
Date: Sun, 10 May 2020 21:05:13 +0000
Message-ID: <87538.rc422700312@nixpkgs.nixlore.dev>
In-Reply-To: <87538.patch.b08f99f0896d@nixpkgs.nixlore.dev>
References: <87538@nixpkgs.nixlore.dev> <87538.patch.b08f99f0896d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87538#discussion_r422700312
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cudd/default.nix b/pkgs/development/libraries/cudd/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  configureFlags = [
> +    "--enable-dddmp"
> +    "--enable-obj"
> +  ];
> +
> +  patches = [
> +    ./cudd.patch

Is this patch submitted upstream? Maybe we can comment link the issue/report?
