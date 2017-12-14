From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nuke openstack (again)
Date: Thu, 14 Dec 2017 23:21:21 +0000
Message-ID: <32637.rc157088994@nixpkgs.nixlore.dev>
In-Reply-To: <32637.patch.71767ee3c757@nixpkgs.nixlore.dev>
References: <32637@nixpkgs.nixlore.dev> <32637.patch.71767ee3c757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32637#discussion_r157088994
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -281,8 +281,8 @@
>        stanchion = 262;
>        riak-cs = 263;
>        infinoted = 264;
> -      keystone = 265;
> -      glance = 266;
> +      # keystone = 265; # unused
> +      # glance = 266; #unused

We usually use `unused` when only either group id or user id is unused.
