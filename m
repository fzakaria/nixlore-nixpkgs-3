From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rankwidth: init at 0.7
Date: Fri, 13 Apr 2018 10:03:17 +0000
Message-ID: <38802.rc181342462@nixpkgs.nixlore.dev>
In-Reply-To: <38802.patch.0c9aaf0814a0@nixpkgs.nixlore.dev>
References: <38802@nixpkgs.nixlore.dev> <38802.patch.0c9aaf0814a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38802#discussion_r181342462
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/rankwidth/default.nix b/pkgs/development/libraries/science/math/rankwidth/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  };
> +
> +  configureFlags = [
> +    "--enable-executable=no" # no igraph dependency
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = http://pholia.tdi.informatik.uni-frankfurt.de/~philipp/software/rw.shtml;

down
