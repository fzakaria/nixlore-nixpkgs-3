From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] percona-server56: init at 5.6.35-80.0
Date: Tue, 18 Apr 2017 19:51:59 +0000
Message-ID: <24998.rc112047447@nixpkgs.nixlore.dev>
In-Reply-To: <24998.patch.2165b48e4afb@nixpkgs.nixlore.dev>
References: <24998@nixpkgs.nixlore.dev> <24998.patch.2165b48e4afb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24998#discussion_r112047447
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10898,6 +10898,8 @@ with pkgs;
>  
>    mongodb248 = callPackage ../servers/nosql/mongodb/2.4.8.nix { };
>  
> +  percona-server56 = callPackage ../servers/sql/percona/5.6.x.nix { };

I would add an alias to percona-server.
