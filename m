From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riak-cs: add to nixpkgs
Date: Fri, 18 Nov 2016 12:17:56 +0000
Message-ID: <20129.rc88647386@nixpkgs.nixlore.dev>
In-Reply-To: <20129.patch.bfc1ba475ab4@nixpkgs.nixlore.dev>
References: <20129@nixpkgs.nixlore.dev> <20129.patch.bfc1ba475ab4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20129#discussion_r88647386
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10189,6 +10189,10 @@ in
>  
>    riak = callPackage ../servers/nosql/riak/2.1.1.nix { };
>  
> +  riak-cs = callPackage ../servers/nosql/riak-cs/2.1.1.nix {

@LnL7 done
