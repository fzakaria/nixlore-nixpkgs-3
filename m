From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rethinkdb: 2.3.6 -> 2.4.0, fix
Date: Fri, 21 Aug 2020 21:20:41 +0000
Message-ID: <87828.rc474975222@nixpkgs.nixlore.dev>
In-Reply-To: <87828.rc432387828@nixpkgs.nixlore.dev>
References: <87828@nixpkgs.nixlore.dev> <87828.rc432387828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87828#discussion_r474975222
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/rethinkdb/default.nix b/pkgs/servers/nosql/rethinkdb/default.nix
> @@ -36,6 +31,8 @@ stdenv.mkDerivation rec {
>      "--lib-path=${jemalloc}/lib"
>    ];
>  
> +  makeFlags = [ "rethinkdb" ];

sounds good to me
